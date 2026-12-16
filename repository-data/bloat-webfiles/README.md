# About the Frontend Build

## Using the task runner

The main task runner is **Gulp 4** which handles the majority of tasks, and with **Webpack** to bundle the scripts.

Source files are processed from `/assets/src/` and outputted to `src/main/resources/site/assets/dist/`.

```bash
# Watch js, scss, images and fonts, and process them everytime they're updated...
npm run dev

# Create the production ready assets (used during Maven build)...
npm run prod

# Run frontend integration and unit tests.
npm run test
```

## How each directory is processed in /assets/src/

```bash
# Fonts files are simply copied to the dist directory.
/fonts/

# Icon font files sare created from SVGs.
/iconfonts/

# Images are optimised and SVG are miminised etc.
/images/

# Modules are defined in tasks/paths.js (see more info below for implementation).
/modules/

# Script file entry points are defined in tasks/paths.js.
/scripts/

# Stylesheets are processed as SCSS.
/styles/
```
## Using modules

The assumption is that the website will be served via http2, so assets are being loaded in small modular packages, referred to as "modules".

All modules are defined in `tasks/paths.js` in the `modules` array, which is used by the task runner to process js, scss, and the assets folder (all of these are optional).

A typical module would look like:

```bash
/assets/src/modules/my-module-name/
    assets/                             # Directory containing assets used by the module.
    index.js                            # Main script file.
    index.scss                          # Main stylesheet file.
```

Modules can be required in Freemarker (.ftl) templates using the `<@requireModule...>` macro (see examples below).

This macro can be used multiple times on the page, and the assets will only be included once. The script and stylesheet are loaded after the main global script, at the end of the `<body>`.

```bash
# Module with script and stylesheet
<@requireModule key="my-module-name" script="true" style="true">

# Only script
<@requireModule key="my-module-name" script="true">

# Only stylesheet
<@requireModule key="my-module-name" style="true">
```

## Adding a module

Steps for adding a module:

1. Create a new directory in `assets/src/modules` directory (e.g. `my-module-name`) with an entry point, `index.js` (optionally include `index.scss` and/or an `assets` sub-folder).
2. Add the directory name to the `task/paths.js` modules array.
3. Run the npm build tasks, e.g. `npm run prod`.
4. Use the custom freemarker function, `<@requireModule key="my-module-name" script="true" style="true">`, on templates requiring the new module.
