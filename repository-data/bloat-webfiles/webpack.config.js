const CopyPlugin = require('copy-webpack-plugin');
const FixStyleOnlyEntriesPlugin = require('webpack-fix-style-only-entries');
const IconfontPlugin = require('iconfont-plugin-webpack');
const MiniCssExtractPlugin = require('mini-css-extract-plugin');
const StylelintPlugin = require('stylelint-webpack-plugin');
const OptimizeCssAssetPlugin = require('optimize-css-assets-webpack-plugin');
const ESLintPlugin = require('eslint-webpack-plugin');
const path = require('path');
const { VueLoaderPlugin } = require('vue-loader');

// Entry points for Vue, JS, and SCSS files and paths for fonts and images.
const { entries, fontPath, imagePath, paths } = require('./tasks/paths');

module.exports = (env, argv) => ({
    stats: {
        children: false,
        entrypoints: false,
        chunks: false,
    },
    // Create JS and CSS sourcemaps if in development mode.
    devtool: argv.mode === 'development' ? 'source-map' : false,
    entry: entries,
    output: {
        filename: '[name].bundle.js',
        path: path.resolve(__dirname, `./${paths.dist}`),
    },
    optimization: {
        splitChunks: {
            cacheGroups: {
                bootstrapVue: {
                test: /[\\/]node_modules[\\/]bootstrap-vue[\\/]/,
                name: 'bootstrap-vue-components',
                chunks: 'async',
                enforce: true,
                },
            },
        },
    },
    module: {
        // Rules to process files based on file type.
        rules: [
            {
                test: /\.(sa|sc|c)ss$/,
                use: [
                    {
                        loader: MiniCssExtractPlugin.loader,
                    },
                    {
                        loader: 'css-loader',
                        options: {
                            url: false,
                        },
                    },
                    // Apply autoprefixer and compress production css.
                    {
                        loader: 'postcss-loader',
                        options: {
                            postcssOptions: {
                                plugins: [
                                    ['autoprefixer'],
                                ],
                            },
                        },
                    },
                    'sass-loader',
                ],
            },
            {
                test: /\.(png|jpg|gif|svg)$/i,
                exclude: /iconfonts/,
                use: [
                    {
                        loader: 'file-loader',
                        options: {
                            outputPath: 'images',
                            name: '[name].[ext]',
                            esModule: false,
                        },
                    },
                ],
            },
            {
                test: /\.(svg|eot|ttf|woff|woff2)$/,
                use: [
                    {
                        loader: 'url-loader',
                        options: {
                            limit: 10000,
                        },
                    },
                ],
            },
            {
                test: /\.vue$/,
                use: 'vue-loader',
            },
            {
                test: /\.ts$/,
                exclude: /node_modules/,
                use: 'ts-loader',
            },
            {
                test: /\.js$/,
                exclude: /node_modules/,
                use: {
                    loader: 'babel-loader',
                    options: {
                        presets: ['@babel/preset-env'],
                    },
                },
            },
        ],
    },
    plugins: [
        // ESLintPlugin disabled - runs via npm test:eslint instead
        // Copy fonts and images folders to dist.
        new CopyPlugin({
            patterns: [
                { from: fontPath,
                    to: './fonts' },
                { from: imagePath,
                    to: './images' },
            ],
        }),
        // Remove created JavaScript files for SCSS only entires.
        new FixStyleOnlyEntriesPlugin(),
        // Create font icons from SVGs.
        new IconfontPlugin({
            src: 'assets/src/iconfonts',
            family: 'icons-global',
            dest: {
                font: 'src/main/resources/site/assets/dist/iconfonts/icons-global.[type]',
                css: 'assets/src/iconfonts/icons-global.scss',
            },
            watch: {
                cwd: __dirname,
                pattern: 'iconfonts/*svg',
            },
            // eslint-disable-next-line global-require
            cssTemplate: require('./assets/src/iconfonts/template'),
        }),
        new MiniCssExtractPlugin({
            filename: '[name].css',
        }),
        new OptimizeCssAssetPlugin({
            assetNameRegExp: /\.optimize\.css$/g,
            cssProcessorOptions: {
                preset: ['default', { discardComments: { removeAll: true } }],
            },
        }),
        new VueLoaderPlugin(),
        new StylelintPlugin({
            files: './assets/src/**/*.{vue,scss}',
            quiet: true,
            // failOnError: true,
        }),
    ],
    resolve: {
        alias: {
            vue$: 'vue/dist/vue.esm.js',
        },
    },
});
