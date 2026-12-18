import Vue from 'vue';
import VsAccordion from './App.vue';
import VsAccordionItem from './components/VsAccordionItem.vue';

// eslint-disable-next-line no-undef, camelcase
__webpack_public_path__ = `${VS.paths.webfiles}/assets/dist/`;

const VsGallery = () => import(/* webpackChunkName: "modules/vs-gallery" */ '../vs-gallery/App.vue');
const VsVideoPlayer = () => import(/* webpackChunkName: "modules/vs-video-player" */ '../vs-video-player/App.vue');

document.querySelectorAll('vs-accordion').forEach((el) => {
    // eslint-disable-next-line no-new
    new Vue({
        el,
        components: {
            VsAccordion,
            VsAccordionItem,
            VsGallery,
            VsVideoPlayer,
        },
    });
});
