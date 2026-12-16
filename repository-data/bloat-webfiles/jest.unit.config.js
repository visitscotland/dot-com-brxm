const {
    globalSetup,
    globalTeardown,
    setupTestFrameworkScriptFile,
    ...config
} = require('./jest.config');

module.exports = {
    ...config,
    testEnvironment: 'jsdom',
    collectCoverageFrom: [
        'assets/src/scripts/global/helpers/*.js',
        'assets/src/modules/vs-form/components/VsLookup.vue',
    ],
    transform: {
        '^.+\\.js$': 'babel-jest',
        '.*\\.(vue)$': '@vue/vue2-jest',
    },
};
