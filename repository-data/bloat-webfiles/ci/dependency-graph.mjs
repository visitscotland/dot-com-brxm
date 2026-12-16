import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { join } from 'node:path';
import { lockGraph } from './dependency-npm.mjs';
import { semver } from './dependency-npm.mjs';

export function locator(value) {
    const match = typeof value === 'string' && value.match(/^((?:@[^/]+\/)?[^@/]+)@(.+)$/);
    if (!match) return null;
    const reference = match[2].replace(/^virtual:[^#]+#/, '');
    return {
        name: match[1],
        reference,
        resolution: `${match[1]}@${reference}`,
    };
}

export function resolutionSelector(value) {
    const match = typeof value === 'string' && value.match(/^(?<name>(?:@[^/]+\/)?[^/@]+)(?:@(?<range>.+))?$/);
    return match?.groups ? {
        ...match.groups,
    } : null;
}

export function matchingPaths(selector, paths) {
    const parsed = resolutionSelector(selector);
    if (!parsed || (parsed.range && !semver.validRange(parsed.range))) return null;
    return paths.filter((p) => p.requestedName === parsed.name
        // npm matches intersecting dependency ranges, not identical Yarn selectors.
        // Unknown specs must remain visible so a proposal cannot claim full proof.
        && (!parsed.range || !semver.validRange(p.constraint) || semver.intersects(parsed.range, p.constraint)));
}

export const parseGraph = (text) => lockGraph(text);

export function installedGraph(root = process.cwd()) {
    return lockGraph(readFileSync(join(root, 'package-lock.json'), 'utf8'));
}

export function assessResolution(selector, configuredPin, graph) {
    const parsed = resolutionSelector(selector);
    const paths = matchingPaths(selector, graph.paths);
    const verified = typeof configuredPin === 'string' && semver.validRange(configuredPin) && paths?.length > 0 && paths.every((p) => p.pathVerified
        && semver.validRange(p.constraint) && semver.minVersion(p.constraint));
    const mismatches = verified ? paths.filter((p) => p.effectiveVersions.some((v) => semver.lt(v, semver.minVersion(p.constraint)))) : [];
    const overrides = verified ? paths.filter((p) => p.effectiveVersions.some((v) => !semver.satisfies(v, p.constraint))) : [];
    return {
        selector,
        name: parsed?.name || null,
        configuredPin,
        effectiveVersions: [...new Set((paths || []).flatMap((p) => p.effectiveVersions))].sort(),
        parents: paths || [],
        status: !parsed || !paths || typeof configuredPin !== 'string' || !semver.validRange(configuredPin) ? 'unassessed' : !paths.length ? graph.complete ? 'unused' : 'unassessed'
            : !verified ? 'unassessed' : mismatches.length ? 'parent-requires-newer'
                : overrides.length ? 'constraint-override' : 'no-parent-mismatch',
        mismatches,
        source: graph.source,
    };
}

export function assertPinEvidence(input, field, selector, after) {
    if (field !== 'overrides') return;
    const paths = matchingPaths(selector, input.paths || []);
    assert.ok(paths, `Unsupported resolution selector ${selector}`);
    const previous = input.pins.find((p) => p.selector === selector);
    if (after === undefined && previous?.status === 'unused') return;
    assert.ok(paths.length && paths.every((p) => p.pathVerified && semver.validRange(p.constraint)),
        `Changed resolution ${selector} needs verified parent paths`);
}

// npm applies the first matching override. Never depend on reordering entries
// or append a different override behind an existing matching selector.
export function resolutionConflicts(input, manifest) {
    const entries = Object.entries(manifest.overrides || {
    });
    return entries.flatMap(([selector, value]) => {
        if (JSON.stringify(input.manifest.overrides?.[selector]) === JSON.stringify(value)) return [];
        const paths = matchingPaths(selector, input.paths || []) || [];
        return entries.filter(([other, target]) => other !== selector && target !== value
            && (matchingPaths(other, paths) || []).length).map(([other, target]) => ({
            selector,
            conflictingSelector: other,
            expected: value,
            conflictingTarget: target,
            diagnostic: `Overlapping overrides ${selector} (${value}) and ${other} (${target}); manual reconciliation required`,
        }));
    });
}

export function verifyGraphChanges(input, manifest, afterGraph) {
    for (const field of ['dependencies', 'devDependencies']) for (const [name, target] of Object.entries(manifest[field] || {
    })) {
        if (target === input.manifest[field]?.[name]) continue;
        const paths = afterGraph.paths.filter((p) => p.workspace && p.requestedName === name);
        if (!paths.length || !semver.validRange(target) || paths.some((p) => !p.pathVerified
            || p.effectiveVersions.some((v) => !semver.satisfies(v, target)))) {
            const error = new Error(`Direct dependency ${name} did not resolve to ${target}`);
            error.details = [{
                selector: name,
                expected: target,
                actualVersions: paths.flatMap((p) => p.effectiveVersions),
                diagnostic: error.message,
            }];
            throw error;
        }
    }
    for (const selector of new Set([...Object.keys(input.manifest.overrides || {
    }), ...Object.keys(manifest.overrides || {
    })])) {
        const before = input.manifest.overrides?.[selector];
        const after = manifest.overrides?.[selector];
        if (JSON.stringify(before) === JSON.stringify(after)) continue;
        try {
            assertPinEvidence(input, 'overrides', selector, after);
            const paths = matchingPaths(selector, afterGraph.paths);
            if (after === undefined) {
                const prior = matchingPaths(selector, input.paths);
                // A parent upgrade can legitimately remove every use of the selector.
                if (!paths.length && !prior.length) continue;
            }
            assert.ok(paths.every((p) => p.pathVerified), `Unverified proposed paths for ${selector}`);
            if (after !== undefined) assert.ok(paths.length && semver.validRange(after)
            && paths.every((p) => p.effectiveVersions.every((v) => semver.satisfies(v, after))),
        `Override ${selector} did not take effect on every matching path`);
        } catch (error) {
            error.details = [{
                selector,
                expected: after,
                actualVersions: [...new Set((matchingPaths(selector, afterGraph.paths) || []).flatMap((p) => p.effectiveVersions))],
                diagnostic: error.message,
            }];
            throw error;
        }
    }
    const prior = new Map();
    for (const p of input.paths || []) {
        const key = `${p.location}:${p.requestedName}`;
        prior.set(key, [...(prior.get(key) || []), ...p.effectiveVersions.filter((v) => semver.valid(v))]);
    }
    for (const p of afterGraph.paths) {
        const versions = prior.get(`${p.location}:${p.requestedName}`);
        if (!versions?.length) continue;
        const minimum = versions.sort(semver.compare)[0];
        assert.ok(p.effectiveVersions.every((v) => !semver.valid(v) || semver.gte(v, minimum)),
            `Proposed lockfile downgrades ${p.requestedName} under ${p.name}`);
    }
}
