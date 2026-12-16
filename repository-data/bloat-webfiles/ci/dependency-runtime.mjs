import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { resolve, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { semver } from './dependency-npm.mjs';

export function checkNodeVersion(root = process.cwd(), actual = process.versions.node) {
    const expected = readFileSync(join(root, '.nvmrc'), 'utf8').trim();
    assert.match(expected, /^\d+\.\d+\.\d+$/);
    assert.equal(actual, expected, 'Use the pinned Node ' + expected + '; got ' + actual);
    return expected;
}

export async function checkInstalledRuntime(root = process.cwd(), actual = process.versions.node) {
    const node = checkNodeVersion(root, actual);
    for (const name of ['webpack', 'webpack-cli', 'sass-loader']) {
        const manifest = JSON.parse(readFileSync(join(root, 'node_modules', name, 'package.json'), 'utf8'));
        assert.ok(semver.validRange(manifest.engines?.node) && semver.satisfies(actual, manifest.engines.node),
            name + '@' + manifest.version + ' requires Node ' + manifest.engines?.node);
    }
    return { node };
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
    try {
        console.log(process.argv[2] === 'check-version' ? checkNodeVersion() : await checkInstalledRuntime());
    } catch (error) {
        console.error('Runtime preflight failed: ' + error.message);
        process.exitCode = 1;
    }
}
