module.exports = {
    root: true,
    env: {
        // this section will be used to determine which APIs are available to us
        // (i.e are we running in a browser environment or a node.js env)
        node: true,
        browser: true,
        'jest/globals': true,
        'cypress/globals': true,
    },
    parserOptions: {
        parser: '@babel/eslint-parser',
        requireConfigFile: false,
        // specifying a module sourcetype prevent eslint from marking import statements as errors
        sourceType: 'module',
    },
    extends: [
        // use the recommended rule set for both plain javascript and vue
        'eslint:recommended',
        'airbnb-base',
        'plugin:vue/recommended',
        'plugin:vue/strongly-recommended',
        'plugin:vuejs-accessibility/recommended',
        'plugin:jest/recommended',
        'plugin:cypress/recommended',
    ],
    plugins: ['vuejs-accessibility', 'jest', 'cypress'],
    rules: {
        indent: ['warn', 4],
        quotes: ['error', 'single'],
        'no-extra-semi': 'off',
        // semi: "off",
        semi: ['error', 'always'],
        'semi-style': ['error', 'last'],
        'object-property-newline': [
            'error',
            {
                allowAllPropertiesOnSameLine: false,
            },
        ],
        'linebreak-style': 0,
        // added by James May 2020
        'space-before-function-paren': 'off',
        'comma-dangle': ['error', 'always-multiline'],
        'object-curly-newline': [
            'error',
            {
                ObjectPattern: { multiline: true },
                ObjectExpression: { consistent: true },
                ImportDeclaration: { consistent: true },
                ExportDeclaration: { consistent: true },
            },
        ],
        'arrow-parens': 'off',
        'no-plusplus': 'off',
        'no-debugger': 'warn',
        'operator-linebreak': [
            'error',
            'after',
            {
                overrides: {
                    '?': 'before',
                    ':': 'before',
                },
            },
        ],
        'newline-per-chained-call': 'off',
        'max-len': ['error', 150],
        'arrow-body-style': ['error', 'as-needed'],
        'no-param-reassign': ['error', { props: false }],
    },
    settings: {
        'import/resolver': {
            node: {},
        },
    },
    overrides: [
        // Modify rules for build scripts
        {
            files: ['src/system.js', '{build,config,test}/**/*'],
            rules: {
                // Disable no-console rule for build scripts
                'no-console': 0,

                // Allow devDeps to be used without error
                'import/no-extraneous-dependencies': [
                    'error',
                    {
                        devDependencies: true,
                    },
                ],
            },
        },
        // Ignore unresolved import for aos scss
        {
            files: ['assets/src/modules/vs-timeline/index.js'],
            rules: {
                'import/no-unresolved': 'off',
            },
        },
        // Ignore jest rules for cypress tests
        {
            files: ['*.cypress.spec.js'],
            rules: {
                'jest/expect-expect': 'off',
            },
        },
        {
            files: ['*.vue'],
            rules: {
                'max-len': 'off',
                'vue/attributes-order': 'off',
                'vue/no-unused-vars': 'error',
                'vue/order-in-components': 'error',
                'vue/this-in-template': 'error',
                'vue/component-name-in-template-casing': [
                    'error',
                    'PascalCase',
                    {
                        registeredComponentsOnly: false,
                    },
                ],
                'vue/script-indent': ['error', 4],
                'vue/html-indent': ['error', 4],
                'vue/max-len': [
                    'error',
                    {
                        code: 150,
                        template: 500,
                        ignoreRegExpLiterals: true,
                        ignoreTemplateLiterals: true,
                    },
                ],
                // "vue/no-v-html": 2,
                'vuejs-accessibility/label-has-for': [
                    2,
                    {
                        required: {
                            some: ['nesting', 'id'],
                        },
                    },
                ],
            },
        },
        // Overrides for Typescript files.
        {
            files: ['*.{ts, tsx}'],
            settings: {
                'import/parsers': {
                    '@typescript-eslint/parser': ['.ts', '.tsx'],
                },
                'import/resolver': {
                    typescript: {
                        project: './tsconfig.json',
                    },
                },
            },
            parserOptions: {
                parser: '@typescript-eslint/parser',
                tsconfigRootDir: __dirname,
                project: './tsconfig.json',
                plugins: [
                    '@typescript-eslint',
                ],
                extends: [
                    'eslint:recommended',
                    'airbnb-base',
                    'plugin:@typescript-eslint/eslint-recommended',
                    'plugin:@typescript-eslint/recommended',
                    'plugin:jest/recommended',
                    'plugin:cypress/recommended',
                ],
            },
        },
    ],
};
