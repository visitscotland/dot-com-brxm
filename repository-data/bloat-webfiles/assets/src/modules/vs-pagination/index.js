import Vue from 'vue';
import VsPagination from './App.vue';

document.querySelectorAll('vs-pagination').forEach((el) => {
    // eslint-disable-next-line no-new
    new Vue({
        el,
        components: {
            VsPagination,
        },
    });
});
