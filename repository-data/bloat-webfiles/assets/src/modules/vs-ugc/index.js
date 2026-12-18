import Vue from 'vue';
import VsUGC from './App.vue';

Vue.component('VsUgc', VsUGC);

document.querySelectorAll('vs-ugc').forEach((el) => {
    const storystreamWrapper = el.getAttribute('storystream-wrapper');
    const storystreamApp = el.getAttribute('storystream-app');

    // eslint-disable-next-line no-new
    new Vue({
        el,
        propsData: {
            storystreamWrapper,
            storystreamApp,
        },
    });
});
