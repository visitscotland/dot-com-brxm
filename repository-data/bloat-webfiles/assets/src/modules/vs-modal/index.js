import Vue from 'vue';
import VsModal from './App.vue';

// Needed for multiple Modal components on one page.
document.querySelectorAll('vs-modal').forEach((el) => {
    // eslint-disable-next-line no-new
    new Vue({
        el,
        components: {
            VsModal,
        },
    });
});
