
/**
 * Root for assets
 */

let root = {
    src:  './assets/src',
    dist: './src/main/resources/site/assets/dist'
}

/**
 * Paths used by task runner.
 */

let paths = {
    src: root.src,
    dist: root.dist,
    fonts: {
        src: root.src  + '/fonts/**/*.+(woff|woff2)',
        dist:root.dist + '/fonts/'
    },
    iconfonts: {
        src: root.src  + '/iconfonts/global/**/*.svg',
        global: {
            filename: 'icons-global',
            svgSrc:  root.src  + '/iconfonts/global/**/*.svg',
            scssSrc: root.src  + '/iconfonts/global/_template.css',
            fontDist:root.dist + '/iconfonts/'
        }
    },
    images: {
        src: root.src  + '/images/**/*.+(png|jpg|gif|svg)',
        dist:root.dist + '/images/'
    },
    modules: {
        src: root.src  + '/modules/',
        srcAssets: root.src  + '/modules/**/assets/**/*',
        dist:root.dist + '/modules/',
    },
    styles: {
        src: root.src  + '/{styles,modules}/**/*.scss',
        dist:root.dist + '/styles/'
    },
    scripts: {
        src: root.src  + '/scripts/',
        dist:root.dist + '/scripts/',
    }
}

/**
 * Create entry points webpack configuration.
 */

let entries = {}

// Fonts
const fontPath = `${root.src}/fonts`

// Icon fonts
entries['iconfonts/icons-global'] = `${root.src}/iconfonts/icons-global.scss`

// Images
const imagePath = `${root.src}/images`

// Modules
const modules = [
    'vs-accordion',
    'vs-form',
    'vs-gallery',
    'vs-list',
    'vs-masonry',
    'vs-modal',
    'vs-pagination',
    'vs-tabs',
    'vs-timeline',
    'vs-ugc',
    'vs-video-player',
]

modules.forEach(module => {
    entries[`modules/${module}/${module}`] = `${root.src}/modules/${module}`
})

// Global scripts
entries['scripts/global/global'] = `${root.src}/scripts/global/index.js`

// Global styles
entries['styles/global/index'] = `${root.src}/styles/global/index.scss`

/**
 * Exports
 */

module.exports = { entries, fontPath, imagePath, paths }
