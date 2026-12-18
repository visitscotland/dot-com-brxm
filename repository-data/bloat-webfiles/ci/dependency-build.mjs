import assert from 'node:assert/strict';
import { spawnSync } from 'node:child_process';
import { mkdirSync, openSync, closeSync, existsSync, readdirSync, readFileSync, writeFileSync, unlinkSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { checkInstalledRuntime } from './dependency-runtime.mjs';
import { npmArgs, npmEnvironment } from './dependency-npm.mjs';

// Same commands as Frontend build and lint; no Java server or browser required.
await checkInstalledRuntime();
mkdirSync('triage-results/build-results', { recursive: true });
const generated = ['src/main/resources/site/assets/dist', 'assets/src/iconfonts/icons-global.scss'];
function generatedFiles(path) {
    if (!existsSync(path)) return [];
    if (path.endsWith('.scss')) return [path];
    return readdirSync(path, { withFileTypes: true }).flatMap((entry) => {
        const file = join(path, entry.name);
        assert.ok(!entry.isSymbolicLink(), `Unexpected symlink in build output: ${file}`);
        return entry.isDirectory() ? generatedFiles(file) : [file];
    });
}
const originals = new Map(generated.flatMap(generatedFiles).map((file) => [file, readFileSync(file)]));
const commands = [
    ['ci', '--no-audit', '--no-fund'],
    ['run', 'test:eslint'],
    ['run', 'prod'],
    ['run', 'test:build'],
    ['run', 'build:dev'],
    ['run', 'test:build'],
];
try {
    for (const [index, args] of commands.entries()) {
        const label = (args[0] === 'run' ? args[1] : args[0]).replace(/[^a-z0-9_-]/gi, '-');
        const log = `triage-results/build-results/${index + 1}-${label}.log`;
        const fd = openSync(log, 'w');
        try {
            const result = spawnSync(process.execPath, npmArgs(...args), {
                stdio: ['ignore', fd, fd], timeout: 300_000, env: npmEnvironment(),
            });
            assert.equal(result.status, 0, `npm ${args.join(' ')} failed; see ${log}`);
        } finally { closeSync(fd); }
    }
} finally {
    // These builds rewrite tracked generated assets. Only manifests/lockfiles
    // belong in a maintenance PR, including when validation fails.
    for (const file of generated.flatMap(generatedFiles)) if (!originals.has(file)) unlinkSync(file);
    for (const [file, contents] of originals) {
        mkdirSync(dirname(file), { recursive: true });
        writeFileSync(file, contents);
    }
}
