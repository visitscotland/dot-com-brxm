import Vue from 'vue';
import VsTabs from './App.vue';
import VsList from '../vs-list/App.vue';
import VsListFilter from '../vs-list/components/VsFilter.vue';

// Needed for multiple Tab components on one page.
document.querySelectorAll('vs-tabs').forEach((el) => {
    // eslint-disable-next-line no-new
    new Vue({
        el,
        components: {
            VsTabs,
            VsList,
            VsListFilter,
        },
    });
});
