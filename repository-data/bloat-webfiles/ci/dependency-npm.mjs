import assert from 'node:assert/strict';
import { createRequire } from 'node:module';
import { existsSync, realpathSync } from 'node:fs';
import { dirname, join, posix } from 'node:path';

const require = createRequire(new URL('../package.json', import.meta.url));
export const semver = require('semver');

export function readLock(text) {
    const lock = JSON.parse(text);
    assert.ok([2, 3].includes(lock.lockfileVersion) && lock.packages?.[''], 'Expected npm package-lock v2/v3');
    return lock;
}

export const packageName = (location, entry) => entry.name || location.split('node_modules/').at(-1);

// Keep physical locations distinct: a safe hoisted copy cannot stand in for a
// vulnerable nested copy of the same package.
export function lockRecords(text) {
    return Object.fromEntries(Object.entries(readLock(text).packages).filter(([location]) => location).map(([location, entry]) => {
        const name = packageName(location, entry);
        return [location, { ...entry, resolution: `${name}@npm:${entry.version}` }];
    }));
}

export function lockGraph(text) {
    const { packages } = readLock(text);
    const paths = [];
    for (const [location, parent] of Object.entries(packages)) {
        const requests = { ...parent.dependencies, ...parent.optionalDependencies,
            ...(location === '' ? parent.devDependencies : {}) };
        for (const [requestedName, constraint] of Object.entries(requests)) {
            let cursor = location;
            let target;
            let targetLocation;
            while (true) {
                targetLocation = `${cursor ? `${cursor}/` : ''}node_modules/${requestedName}`;
                target = packages[targetLocation];
                if (target || !cursor) break;
                cursor = posix.dirname(cursor);
                while (cursor !== '.' && (posix.basename(cursor) === 'node_modules' || posix.basename(cursor).startsWith('@'))) cursor = posix.dirname(cursor);
                if (cursor === '.') cursor = '';
            }
            const name = location ? packageName(location, parent) : parent.name;
            const valid = semver.validRange(constraint) && target && !target.link && semver.valid(target.version);
            // Platform-specific optional packages may legitimately be absent.
            if (!target && Object.hasOwn(parent.optionalDependencies || {}, requestedName)) continue;
            paths.push({
                name, version: parent.version, resolution: `${name}@npm:${parent.version}`,
                parentReference: `npm:${parent.version}`, workspace: location === '',
                location, targetLocation, requestedName,
                targetName: target ? packageName(targetLocation, target) : requestedName,
                declaredRange: constraint, constraint,
                effectiveVersions: target?.version ? [target.version] : [],
                pathVerified: Boolean(valid),
            });
        }
    }
    return { complete: true, source: 'npm-package-lock', paths };
}

export function npmArgs(...args) {
    const candidates = [process.env.npm_execpath,
        join(dirname(process.execPath), 'node_modules/npm/bin/npm-cli.js'),
        join(dirname(process.execPath), '../lib/node_modules/npm/bin/npm-cli.js')];
    const cli = candidates.find((file) => file && existsSync(file));
    assert.ok(cli, 'Cannot locate the npm CLI for this Node installation');
    return [realpathSync(cli), ...args];
}

export const npmEnvironment = () => ({
    ...Object.fromEntries(Object.entries(process.env).filter(([name]) => !/TOKEN|SECRET|PASSWORD|CREDENTIAL/i.test(name))),
    PUPPETEER_SKIP_DOWNLOAD: 'true',
});
