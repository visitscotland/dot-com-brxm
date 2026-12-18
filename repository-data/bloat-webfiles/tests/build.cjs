const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const dist = path.resolve(__dirname, '../src/main/resources/site/assets/dist');
const requiredAssets = [
    'scripts/global/global.bundle.js',
    'styles/global/index.css',
    'modules/vs-form/vs-form.bundle.js',
    'modules/vs-form/vs-form.css',
    'modules/vs-gallery/vs-gallery.bundle.js',
    'modules/vs-gallery/vs-gallery.css',
    'modules/photoswipe.bundle.js',
    'modules/photoswipe-ui-default.bundle.js',
    'iconfonts/icons-global.woff',
    'fonts/eveleth-clean-regular.woff2',
];

for (const asset of requiredAssets) {
    const file = path.join(dist, asset);
    assert.ok(fs.existsSync(file), `Missing build asset: ${asset}`);
    const stat = fs.statSync(file);
    assert.ok(stat.isFile() && stat.size > 0, `Empty or invalid build asset: ${asset}`);
}

console.log(`Verified ${requiredAssets.length} non-empty build assets.`);
