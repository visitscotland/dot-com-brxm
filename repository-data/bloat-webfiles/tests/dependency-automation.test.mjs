import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, mkdtempSync, mkdirSync, writeFileSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import vm from 'node:vm';
import { createRequire } from 'node:module';
import { execFileSync } from 'node:child_process';
import { lockGraph, lockRecords } from '../ci/dependency-npm.mjs';
import { inventory, prepare, releaseCandidates } from '../ci/prepare-dependency-maintenance.mjs';
import { planGroups, proposalFor } from '../ci/dependency-plan.mjs';
import { candidateManifest, reserveAttempt, installCandidate } from '../ci/dependency-candidate.mjs';
import { verifyGraphChanges, matchingPaths, assessResolution } from '../ci/dependency-graph.mjs';
import { assess, renderBody } from '../ci/dependency-maintenance.mjs';
import { shouldRun, completedState } from '../ci/dependency-maintenance-state.mjs';
import { replaceOld } from '../ci/replace-maintenance-pr.mjs';
import { collect } from '../ci/collect-dependency-evidence.mjs';
import { validateNewReleases } from '../ci/dependency-release-age.mjs';
import { prepareHost, reviewCheck } from '../ci/dependency-host.mjs';

const require = createRequire(import.meta.url);
const now = Date.parse('2026-11-23T12:00:00Z');
const base = 'a'.repeat(40);
const repository = 'visitscotland/dot-org-brxm';
const manifest = { name: 'site', version: '1.0.0', dependencies: { parent: '^1.0.0' } };
const lock = (version = '1.0.0') => JSON.stringify({
    name: 'site', version: '1.0.0', lockfileVersion: 3,
    packages: {
        '': manifest,
        'node_modules/parent': { version: '1.0.0', dependencies: { child: '^1.0.0' } },
        'node_modules/child': { version },
        'node_modules/other': { version: '1.0.0', dependencies: { child: '^2.0.0' } },
        'node_modules/other/node_modules/child': { version: '2.0.0' },
    },
});
const alert = (number = 1, ecosystem = 'npm', path = 'repository-data/webfiles/package-lock.json') => ({
    number, html_url: `https://github.com/${repository}/security/dependabot/${number}`,
    dependency: { package: { name: 'child', ecosystem }, manifest_path: path },
    security_advisory: { severity: 'high' },
    security_vulnerability: { vulnerable_version_range: '<1.0.1', first_patched_version: { identifier: '1.0.1' } },
});
function evidence() {
    return { status: 'complete', mode: 'live', repository, collectedAt: new Date(now).toISOString(),
        baseline: { data: { sha: base } }, alerts: { data: [alert()] },
        files: { 'package.json': { data: { content: structuredClone(manifest) } }, 'package-lock.json': { data: { content: lock() } } } };
}
async function prepared() {
    return prepare(evidence(), {
        graph: lockGraph(lock()), now, ageMs: 7 * 86400_000, nodeVersion: '22.23.5', policyHash: 'policy',
        registryRead: async () => ({ time: { '1.0.1': '2026-10-01T00:00:00Z' },
            versions: { '1.0.1': { version: '1.0.1', dependencies: {}, engines: { node: '>=22' } } } }),
    });
}

test('npm graph keeps hoisted and nested versions on their real parent paths', () => {
    const graph = lockGraph(lock());
    assert.equal(graph.paths.find((p) => p.name === 'parent').effectiveVersions[0], '1.0.0');
    assert.equal(graph.paths.find((p) => p.name === 'other').effectiveVersions[0], '2.0.0');
    assert.equal(graph.paths.filter((p) => p.workspace).length, 1);
    assert.equal(Object.values(lockRecords(lock())).filter((p) => p.resolution.startsWith('child@npm:')).length, 2);
});

test('legacy or malformed lockfiles fail closed', () => {
    for (const value of ['not json', '{}', '{"lockfileVersion":1}']) assert.throws(() => lockGraph(value));
});

test('unresolved required dependencies are unverified, not silently safe', () => {
    const value = JSON.parse(lock()); delete value.packages['node_modules/child'];
    assert.equal(lockGraph(JSON.stringify(value)).paths.find((p) => p.name === 'parent').pathVerified, false);
});

test('npm overrides match intersecting ranges and unsupported references remain unassessed', () => {
    const paths = lockGraph(lock()).paths;
    const broader = paths.map((p) => p.name === 'parent' ? { ...p, constraint: '>=1 <2' } : p);
    assert.equal(matchingPaths('child@^1.0.0', broader).length, 1);
    assert.equal(assessResolution('child', '$other', { paths, complete: true }).status, 'unassessed');
    assert.equal(assessResolution('parent/child', '1.0.1', { paths, complete: true }).status, 'unassessed');
});

test('inventory attributes only the vulnerable copy, not the safe nested copy', () => {
    const result = inventory(evidence(), { graph: lockGraph(lock()) });
    assert.deepEqual(result.triage.packages[0].affectedVersions, ['1.0.0']);
});

test('prepared remediation uses a range-qualified npm override and verifies its effect', async () => {
    const input = await prepared();
    assert.equal(input.registryComplete, true);
    const plan = planGroups(input);
    assert.equal(plan.groups.length, 1);
    const proposal = proposalFor(plan, plan.groups);
    assert.equal(proposal.changes[0].field, 'overrides');
    assert.equal(proposal.changes[0].name, 'child@^1.0.0');
    const candidate = candidateManifest(input, proposal, manifest);
    assert.equal(candidate.overrides['child@^1.0.0'], '1.0.1');
    verifyGraphChanges(input, candidate, lockGraph(lock('1.0.1')));
    assert.throws(() => verifyGraphChanges(input, candidate, lockGraph(lock())), /did not take effect/);
});

test('direct fixes edit dependencies instead of causing npm EOVERRIDE', async () => {
    const input = await prepared();
    input.manifest.dependencies.child = '^1.0.0';
    input.paths = input.paths.filter((p) => p.requestedName === 'child' && p.name === 'parent').map((p) => ({ ...p, workspace: true }));
    const plan = planGroups(input);
    assert.equal(plan.groups[0].edits[0].field, 'dependencies');
    assert.equal(plan.groups[0].edits[0].name, 'child');
});

test('new and engine-incompatible releases are not eligible candidates', async () => {
    const input = await prepared();
    assert.equal(input.releases.child[0].version, '1.0.1');
    const result = await prepare(evidence(), { graph: lockGraph(lock()), now, ageMs: 7 * 86400_000,
        nodeVersion: '22.23.5', policyHash: 'policy', registryRead: async () => ({
            time: { '1.0.1': new Date(now).toISOString(), '1.0.2': '2026-10-01T00:00:00Z' },
            versions: { '1.0.1': { version: '1.0.1' }, '1.0.2': { version: '1.0.2', engines: { node: '>=99' } } },
        }) });
    assert.deepEqual(result.releases.child, []);
});

test('incomplete registry collection cannot become a successful no-op', async () => {
    const result = await prepare(evidence(), { graph: lockGraph(lock()), now, nodeVersion: '22.23.5',
        policyHash: 'policy', registryRead: async () => { throw new Error('unavailable'); } });
    assert.equal(result.registryComplete, false);
    assert.ok(result.gaps.length);
});

test('npm installation also age-checks transitive versions introduced by the solver', async () => {
    const registry = (published) => async () => ({ time: { '1.0.1': published }, versions: { '1.0.1': { version: '1.0.1' } } });
    await validateNewReleases(lock(), lock('1.0.1'), registry('2026-10-01T00:00:00Z'), now);
    await assert.rejects(validateNewReleases(lock(), lock('1.0.1'), registry(new Date(now).toISOString()), now), /Release-age/);
    await assert.rejects(validateNewReleases(lock(), lock('1.0.1'), async () => { throw new Error('network'); }, now), /network/);
});

test('unknown versions, source-file edits and out-of-constraint overrides are rejected', async () => {
    const input = await prepared();
    const proposal = proposalFor(planGroups(input), planGroups(input).groups);
    for (const edit of [{ ...proposal.changes[0], value: '99.0.0' },
        { ...proposal.changes[0], field: 'scripts' }, { ...proposal.changes[0], name: 'child@^2.0.0' }]) {
        assert.throws(() => candidateManifest(input, { ...proposal, changes: [edit] }, manifest));
    }
});

test('candidate installs have a three-attempt budget and reject identical retries', () => {
    const state = { attempts: 0, hashes: [] };
    const next = reserveAttempt(state, 'candidate');
    assert.throws(() => reserveAttempt(next, 'candidate'), /Identical/);
    assert.throws(() => reserveAttempt({ attempts: 3, hashes: [] }, 'other'), /budget/);
});

test('failed npm install restores the last manifest and lockfile', () => {
    const root = mkdtempSync(join(tmpdir(), 'dotorg-candidate-'));
    try {
        mkdirSync(join(root, 'triage-results/candidate'), { recursive: true });
        writeFileSync(join(root, 'package.json'), '{"changed":true}');
        writeFileSync(join(root, 'package-lock.json'), 'changed');
        const state = { attempts: 0, hashes: [], manifest: JSON.stringify(manifest), lock: lock() };
        let args;
        const result = installCandidate(root, state, (_command, commandArgs) => { args = commandArgs; return { status: 1 }; });
        assert.equal(result.passed, false); assert.equal(result.rolledBack, true);
        assert.ok(args.includes('--ignore-scripts'));
        assert.equal(readFileSync(join(root, 'package-lock.json'), 'utf8'), lock());
        assert.equal(readFileSync(join(root, 'package.json'), 'utf8'), state.manifest);
    } finally { rmSync(root, { recursive: true, force: true }); }
});

test('reports preserve unresolved alerts and only claim lock-evidenced expected fixes', async () => {
    const input = await prepared();
    const outcomes = assess(evidence(), input.triage, lock('1.0.1'));
    assert.equal(outcomes[0].outcome, 'expected-fixed');
    const unresolved = assess(evidence(), input.triage, lock());
    assert.equal(unresolved[0].outcome, 'unresolved');
    assert.match(renderBody(evidence(), 'report', unresolved), /NOT FIXED/);
});

test('cache only suppresses unchanged, reviewed, unexpired results', async () => {
    const input = { registryComplete: true, fingerprint: 'same', repository, baselineSha: base };
    const validation = { passed: true, analysisComplete: true, reviewAccepted: true,
        fingerprint: 'same', base, changed: [], remediationStatus: 'not-attempted' };
    const previous = completedState(input, validation, { runId: '1', now });
    assert.equal(await shouldRun(input, previous, { now }), false);
    assert.equal(await shouldRun(input, previous, { now, force: true }), true);
    assert.equal(await shouldRun(input, previous, { now: now + 7 * 86400_000 }), true);
    assert.equal(await shouldRun({ ...input, fingerprint: 'new' }, previous, { now }), true);
    assert.throws(() => completedState(input, { ...validation, reviewAccepted: false }, { runId: '1', now }));
});

test('host no-op requires exact immutable review evidence and the right output type', async () => {
    const root = mkdtempSync(join(tmpdir(), 'dotorg-host-'));
    const app = join(root, 'repository-data/webfiles');
    const previousSha = process.env.GITHUB_SHA;
    try {
        mkdirSync(join(app, 'triage-results'), { recursive: true });
        writeFileSync(join(root, '.gitignore'), 'triage-results/\n');
        writeFileSync(join(app, 'package.json'), JSON.stringify(manifest));
        writeFileSync(join(app, 'package-lock.json'), lock());
        const git = (...args) => execFileSync('git', args, { cwd: root, encoding: 'utf8', stdio: ['ignore', 'pipe', 'pipe'] }).trim();
        git('init'); git('add', '.');
        git('-c', 'user.name=Test', '-c', 'user.email=test@example.com', '-c', 'commit.gpgsign=false', 'commit', '-m', 'baseline');
        process.env.GITHUB_SHA = git('rev-parse', 'HEAD');
        const e = evidence(); e.alerts.data = []; e.baseline.data.sha = process.env.GITHUB_SHA;
        const input = await prepare(e, { graph: lockGraph(lock()), now, ageMs: 7 * 86400_000,
            nodeVersion: '22.23.5', policyHash: 'policy', registryRead: async () => { throw new Error('No registry reads expected'); } });
        writeFileSync(join(app, 'triage-results/evidence.json'), JSON.stringify(e));
        writeFileSync(join(app, 'triage-results/agent-input.json'), JSON.stringify(input));
        const hash = prepareHost(app);
        assert.throws(() => reviewCheck(app, hash, '["create_pull_request"]', 'false'), /requires exactly/);
        writeFileSync(join(app, 'triage-results/pr-body.md'), 'tampered');
        assert.throws(() => reviewCheck(app, hash, '["noop"]', 'false'), /changed the host-prepared/);
    } finally {
        if (previousSha === undefined) delete process.env.GITHUB_SHA; else process.env.GITHUB_SHA = previousSha;
        rmSync(root, { recursive: true, force: true });
    }
});

test('collector scopes npm alerts to the frontend and propagates API failures', async () => {
    const read = async (path) => {
        if (path.endsWith('/commits/main')) return { data: { sha: base } };
        if (path.includes('/contents/')) return { data: { encoding: 'base64', content: Buffer.from(path.includes('package-lock') ? lock() : JSON.stringify(manifest)).toString('base64') } };
        if (path.includes('/dependabot/alerts')) return { data: [alert(), alert(2, 'maven', 'pom.xml'), alert(3, 'npm', 'other/package.json')] };
        return { data: { default_branch: 'main' } };
    };
    const result = await collect(repository, read, { profile: 'maintenance' });
    assert.equal(result.status, 'complete'); assert.deepEqual(result.alerts.data.map((a) => a.number), [1]);
    const partial = await collect(repository, async (path) => { if (path.includes('/alerts')) throw new Error('denied'); return read(path); }, { profile: 'maintenance' });
    assert.equal(partial.status, 'incomplete');
});

const workflow = readFileSync(new URL('../../../.github/workflows/dependabot-auto-merge.yml', import.meta.url), 'utf8');
const alignmentSource = workflow.slice(workflow.indexOf('function evaluateLockfileAlignment('), workflow.indexOf('// END LOCKFILE ALIGNMENT CHECK'));
const alignment = vm.runInNewContext(`(${alignmentSource.trim()})`, { require, Buffer });
function alignmentLock(version) {
    return { name: 'site', lockfileVersion: 3, packages: { '': structuredClone(manifest),
        'node_modules/child': { version, resolved: `https://registry.npmjs.org/child/-/child-${version}.tgz`, integrity: 'sha512-YWJjZA==' } } };
}
test('metadata-free lockfile alignment accepts only stable forward patch/minor changes', () => {
    assert.equal(alignment(JSON.stringify(alignmentLock('1.0.0')), JSON.stringify(alignmentLock('1.1.0'))).length, 1);
    for (const version of ['2.0.0', '0.9.0', '1.0.0', '1.1.0-beta.1']) assert.equal(alignment(JSON.stringify(alignmentLock('1.0.0')), JSON.stringify(alignmentLock(version))), null);
});
test('lockfile alignment rejects changed dependency structure, root declarations and registries', () => {
    const before = alignmentLock('1.0.0');
    for (const mutate of [
        (v) => { v.packages['node_modules/child'].dependencies = { surprise: '*' }; },
        (v) => { v.packages[''].dependencies = { different: '*' }; },
        (v) => { v.packages['node_modules/child'].resolved = 'https://example.com/other.tgz'; },
        (v) => { v.packages['node_modules/new'] = { version: '1.0.0' }; },
    ]) {
        const after = alignmentLock('1.0.1'); mutate(after);
        assert.equal(alignment(JSON.stringify(before), JSON.stringify(after)), null);
    }
});

test('privileged evaluator never checks out or runs PR code and restricts file scope', () => {
    assert.doesNotMatch(workflow, /uses: actions\/checkout|npm (?:ci|install)/);
    assert.match(workflow, /head\.repo\.full_name == github\.repository/);
    assert.match(workflow, /repository-data\/webfiles\/package-lock.json/);
    assert.match(workflow, /--match-head-commit/);
    assert.match(workflow, /commit_id=\$\{EXPECTED_HEAD\}/);
});

function evaluatePR({ update = 'version-update:semver-patch', ecosystem = 'npm_and_yarn',
    files = [{ filename: 'repository-data/webfiles/package-lock.json', status: 'modified' }],
    author = 'dependabot[bot]', headRepository = repository, headChanges = false } = {}) {
    const calls = [];
    let reads = 0;
    const pr = { state: 'open', draft: false, user: { login: author }, changed_files: files.length,
        head: { sha: base, repo: { full_name: headRepository } }, base: { sha: 'b'.repeat(40) } };
    const fakeRequire = (name) => {
        if (name === 'node:fs') return { appendFileSync() {} };
        if (name !== 'node:child_process') return require(name);
        return { execFileSync: (_command, args) => {
            calls.push(args);
            if (args[0] !== 'api') return '';
            const endpoint = args.find((value) => value.startsWith('repos/'));
            if (args.includes('--method')) return '{}';
            if (endpoint.includes('/files?')) return JSON.stringify([files]);
            if (endpoint.includes('/reviews?') || endpoint.includes('/comments?')) return '[[]]';
            if (endpoint.includes('/contents/')) return JSON.stringify({ encoding: 'base64', content: Buffer.from(JSON.stringify(
                alignmentLock(endpoint.includes('ref=' + base) ? '1.0.1' : '1.0.0'))).toString('base64') });
            reads += 1;
            return JSON.stringify({ ...pr, head: { ...pr.head, sha: headChanges && reads > 1 ? 'c'.repeat(40) : base } });
        } };
    };
    const script = workflow.slice(workflow.indexOf('(() => {'), workflow.lastIndexOf('})();') + 5);
    vm.runInNewContext(script, { require: fakeRequire, Buffer, console: { log() {} }, process: { env: {
        GH_REPO: repository, PR_NUMBER: '42', EXPECTED_HEAD: base, UPDATE_TYPE: update,
        PACKAGE_ECOSYSTEM: ecosystem, GITHUB_STEP_SUMMARY: 'unused',
    } } });
    return calls;
}

test('eligible Dependabot patch is approved at its head and queued for squash auto-merge', () => {
    const calls = evaluatePR();
    assert.ok(calls.some((args) => args.includes('event=APPROVE') && args.includes(`commit_id=${base}`)));
    assert.ok(calls.some((args) => args[0] === 'pr' && args.includes('--auto') && args.includes('--squash') && args.includes('--match-head-commit')));
});

for (const [name, options] of [
    ['major', { update: 'version-update:semver-major' }],
    ['Maven', { ecosystem: 'maven' }],
    ['source changes', { files: [{ filename: 'repository-data/webfiles/assets/src/example.js', status: 'modified' }] }],
    ['human author', { author: 'human' }],
    ['fork', { headRepository: 'other/fork' }],
]) test(`${name} does not receive approval or auto-merge`, () => {
    const calls = evaluatePR(options);
    assert.ok(!calls.some((args) => args.includes('event=APPROVE') || args[0] === 'pr'));
});

test('a head change during evaluation prevents approval and missing metadata uses the verified npm fallback', () => {
    assert.throws(() => evaluatePR({ headChanges: true }), /PR changed/);
    assert.ok(evaluatePR({ update: '' }).some((args) => args.includes('event=APPROVE')));
});

test('replacement does not close a human PR or one with uncovered expected fixes', async () => {
    const body = (number) => renderBody(evidence(), 'report', [{ number, package: 'child', severity: 'high',
        url: `https://github.com/${repository}/security/dependabot/${number}`, outcome: 'expected-fixed', reason: 'fixed', remaining: [] }]);
    const pr = (number, user = 'github-actions[bot]') => ({ number, state: 'open', user: { login: user },
        head: { repo: { full_name: repository } }, base: { ref: 'main' }, title: '[dependency-maintenance] update', body: body(number) });
    const replacement = pr(3); const older = [pr(1, 'human'), pr(2)];
    const writes = [];
    const closed = await replaceOld(repository, 3, async (path, method) => {
        if (method) writes.push(path);
        if (path.includes('?')) return older;
        const number = Number(path.split('/').at(-1)); return number === 3 ? replacement : older.find((p) => p.number === number);
    });
    assert.deepEqual(closed, []); assert.deepEqual(writes, []);
});
