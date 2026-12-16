import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { lockRecords, semver } from './dependency-npm.mjs';
import { readJson } from './dependency-http.mjs';

// npm 10 has no Yarn-style age gate. Enforce the same seven-day policy on
// every newly resolved version, including transitive additions during install.
export async function validateNewReleases(before, after, registryRead, now = Date.now(), node = process.versions.node) {
    const previous = new Set(Object.values(lockRecords(before)).map((entry) => entry.resolution));
    const introduced = [...new Map(Object.values(lockRecords(after)).filter((entry) => !previous.has(entry.resolution))
        .map((entry) => [entry.resolution, entry])).values()];
    const names = [...new Set(introduced.map((entry) => entry.resolution.match(/^(.+)@npm:/)[1]))];
    assert.ok(names.length <= 100, 'Too many new packages for bounded release-age verification');
    for (const name of names) {
        const metadata = await registryRead(name);
        for (const entry of introduced.filter((item) => item.resolution.startsWith(`${name}@npm:`))) {
            const version = metadata.versions?.[entry.version];
            const published = Date.parse(metadata.time?.[entry.version]);
            assert.ok(semver.valid(entry.version) && !semver.prerelease(entry.version) && version && !version.deprecated,
                `Unverified, deprecated or prerelease candidate ${name}@${entry.version}`);
            assert.ok(Number.isFinite(published) && published <= now - 7 * 86400_000,
                `Release-age policy defers ${name}@${entry.version}`);
            assert.ok(!version.engines?.node || (semver.validRange(version.engines.node) && semver.satisfies(node, version.engines.node)),
                `Node-incompatible candidate ${name}@${entry.version}`);
        }
    }
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
    try {
        const evidence = JSON.parse(readFileSync('triage-results/evidence.json', 'utf8'));
        await validateNewReleases(evidence.files['package-lock.json'].data.content, readFileSync('package-lock.json', 'utf8'),
            async (name) => (await readJson(`https://registry.npmjs.org/${encodeURIComponent(name)}`)).data);
    } catch (error) {
        console.error(error.message);
        process.exitCode = 1;
    }
}
