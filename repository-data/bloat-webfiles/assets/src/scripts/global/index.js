// eslint-disable-next-line no-undef, camelcase
__webpack_public_path__ = `${VS.paths.webfiles}/assets/dist/`;

// global vendor scripts (these are assumed to be include by other component scripts).
require('es6-promise').polyfill();
require('smoothscroll-polyfill').polyfill();
require('nodelist-foreach-polyfill');
require('string.prototype.endswith');
require('lazysizes');
require('lazysizes/plugins/bgset/ls.bgset');
require('lazysizes/plugins/unveilhooks/ls.unveilhooks');
require('element-closest');

// custom 'in-house' scripts.
require('./inc/btn-menu');
require('./inc/custom-event-polyfill');
require('./inc/header-search');
require('./inc/main-navigation');
require('./inc/mobile-navigation');

/* Scripts that are not required on every page */

// Standard article read time.
if (document.querySelector('.article-read-time')) {
    import(/* webpackChunkName: "article-read-time" */ './inc/article-read-time.ts').then((module) => module.default());
}

// Load the "back to top button" script once the user starts scrolling.
window.addEventListener('scroll', () => {
    if (window.pageYOffset > window.innerHeight / 3) {
        import(/* webpackChunkName: "back-to-top" */ './inc/back-to-top').then((module) => module.default());
    }
});

// Show / hide hero banner image credits
if (document.querySelector('.banner__credit__details')) {
    import(/* webpackChunkName: "banner-credit" */ './inc/banner').then((module) => module.default());
}

// card-click-proxy - only pages containing cards.
if (document.querySelector('.js-clickProxy')) {
    import(/* webpackChunkName: "card-click-proxy" */ './inc/card-click-proxy').then((module) => module.default());
}

// submit-and-download - only pages containing js hook.
if (document.querySelector('.js-submit-and-download')) {
    import(/* webpackChunkName: "submit-and-download" */ './inc/submit-and-download').then((module) => module.default());
}

// downlaod-pdf-btn - only pages with download pdf btn (e.g. timeline)
if (document.querySelector('.download-pdf-btn')) {
    import(/* webpackChunkName: "download-pdf-btn" */ './inc/download-pdf-btn').then((module) => module.default());
}

// form-multi-conditionals - form pages
// recaptcha-callback - form pages
if (document.querySelector('#eforms')) {
    import(/* webpackChunkName: "form" */ './inc/form-multi-conditionals').then((module) => module.default());
    import(/* webpackChunkName: "form" */ './inc/recaptcha-callback').then((module) => module.default());
}
