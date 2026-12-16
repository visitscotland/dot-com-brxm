import Vue from 'vue';
import VsGallery from './App.vue';

// Needed for multiple Gallery components on one page.
document.querySelectorAll('vs-gallery').forEach((el) => {
    // eslint-disable-next-line no-new
    new Vue({
        el,
        components: {
            VsGallery,
        },
    });
});
