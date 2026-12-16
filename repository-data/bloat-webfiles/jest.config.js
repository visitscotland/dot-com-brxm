module.exports = {
    moduleFileExtensions: ['js', 'json', 'vue'],
    transform: {
        '^.+\\.js$': './node_modules/babel-jest',
        '.*\\.(vue)$': './node_modules/vue-jest'
    },
    moduleNameMapper: {
        '@/(.*)$': '<rootDir>/assets/src/modules/$1'
    },
    collectCoverage: true,
    collectCoverageFrom: [
        'assets/src/scripts/global/helpers/*.js',
        'assets/src/modules/example-vue-component/**/*.{js,vue}'
    ],
    coverageReporters: ['json', 'lcov', 'html'],
    globalSetup: './tests/setup.js',
    globalTeardown: './tests/teardown.js',
    testEnvironment: './tests/environment.js',
    setupTestFrameworkScriptFile: './jest.setup.js'
}
