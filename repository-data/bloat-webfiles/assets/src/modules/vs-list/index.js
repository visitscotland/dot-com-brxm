import Vue from 'vue';
import VsList from './App.vue';
import VsListFilter from './components/VsFilter.vue';

// Needed for multiple list components on one page.
document.querySelectorAll('vs-list').forEach((el) => {
    // eslint-disable-next-line no-new
    new Vue({
        el,
        components: {
            VsList,
            VsListFilter,
        },
    });
});
