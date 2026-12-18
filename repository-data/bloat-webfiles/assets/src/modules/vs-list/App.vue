<template>
    <div
        class="vs-list"
        data-test="vs-list"
    >
        <div class="clearfix">
            <slot name="list-heading" />
            <slot name="list-filters" />
            <button
                v-if="listFilters.length > 3"
                @click="toggleVisibleFilters"
                @keyup.enter.prevent="toggleVisibleFilters"
                class="button button--link"
            >
                <span v-if="!showingAllFilters">{{ labels.seeMore }}</span>
                <span v-else>{{ labels.seeLess }}</span>
            </button>
        </div>
        <div
            class="vs-list__current-filters mb-3"
            id="vs-list__current-filters"
            :aria-hidden="ariaHide"
        >
            <div
                class="vs-list__current-filters__list"
                aria-live="assertive"
            >
                <p v-if="labels.timeZoneMsg">
                    {{ labels.timeZoneMsg }}
                </p>
                <span v-if="tabName && tabName === 'past'">{{ labels.filtersPast }}</span>
                <span v-else-if="currentFilters.length === 0">{{ labels.filtersDefault }}</span>
                <span v-else>{{ labels.filtersApplied }}</span>
                <button
                    v-for="currentFilter in currentFilters"
                    :key="currentFilter.key"
                    @click="removeFilter(currentFilter)"
                    @keyup.enter.prevent="removeFilter(currentFilter)"
                    class="button button--tag button--icon-right mr-1 mb-1"
                    :aria-label="`Remove ${currentFilter.label} from filter`"
                >
                    {{ currentFilter.label }}
                    <i class="icon icon-cross" />
                </button>
            </div>
            <div
                v-if="downloadShare"
                class="vs-list__current-filters__cta"
            >
                <a
                    v-if="!noResults"
                    href="#"
                    class="download-link"
                    @click="downloadFilteredList"
                    @keyup.enter.prevent="downloadFilteredList"
                >
                    {{ labels.downloadLabel }}
                </a>
            </div>
        </div>
        <div
            v-if="noResults"
            class="vs-list__no-results"
            :aria-hidden="ariaHide"
        >
            {{ labels.noResults }}
        </div>
        <div
            v-else
            :aria-hidden="ariaHide"
        >
            <div
                class="vs-list__wrapper"
                ref="listItemsWrapper"
            >
                <div ref="listItemsWrapperInner">
                    <slot
                        v-if="showSlotListItems"
                        name="list-items"
                    />
                    <div
                        v-else
                        v-html="listItemsHTML"
                    />
                </div>
            </div>
            <VsPagination
                v-if="paginate"
                :per-page="pageSize.toString()"
                :rows="(totalPages * pageSize).toString()"
                :total-pages="totalPages.toString()"
                @change="paginateClicked"
                :labels="labels.pagination"
            />
        </div>
    </div>
</template>

<script>
import axios from 'axios';
import cardClickProxy from '../../scripts/global/inc/card-click-proxy';

// eslint-disable-next-line no-undef, camelcase
__webpack_public_path__ = `${VS.paths.webfiles}/assets/dist/`;

const VsPagination = () => import(/* webpackChunkName: "modules/vs-pagination" */ '../vs-pagination/App.vue');

export default {
    components: {
        VsPagination,
    },
    props: {
        api: {
            type: String,
            required: true,
        },
        listName: {
            type: String,
            required: true,
        },
        apiCallDefault: {
            type: Boolean,
            required: false,
        },
        apiAppendQuerystring: {
            type: String,
            required: false,
            default: '',
        },
        initTotalPages: {
            type: Number,
            required: true,
        },
        labels: {
            type: Object,
            required: true,
        },
        pageSize: {
            type: Number,
            required: true,
        },
        paginate: {
            type: Boolean,
            required: false,
            default: true,
        },
        downloadShare: {
            type: Boolean,
            required: false,
            default: false,
        },
        tabName: {
            type: String,
            required: false,
            default: '',
        },
    },
    data() {
        return {
            currentFilters: [],
            currentPage: 0,
            noResults: false,
            totalPages: null,
            showSlotListItems: true,
            showLoadedListItems: false,
            listItemsHTML: '',
            listHeight: 'auto',
            pauseApiCall: false,
            downloadQueryString: '',
            showingAllFilters: false,
            listFilters: [],
            ariaHide: false,
        };
    },
    created() {
        // update filters when filter triggers event.
        this.$on('filterschanged', () => {
            this.updateFilters();
        });

        this.$on('toggledropdown', () => {
            this.toggleAriaHide();
        });

        if (this.apiCallDefault) {
            this.updateList();
        }

        // set total pages.
        this.totalPages = this.initTotalPages;
    },
    mounted() {
        this.listFilters = this.$children.filter((el) => el.filterkey);

        this.addPaginationEventListeners();
        this.updateListHeight(true);

        // If user got here using back or forward button and we have local storage
        if (
            window.performance &&
            window.performance.navigation.type === window.performance.navigation.TYPE_BACK_FORWARD &&
            typeof window.localStorage !== 'undefined'
        ) {
            this.resetToPreviousQuery();
        } else {
            // remove our stored querystring
            this.removeLocalStorageQuery();
        }

        // update height of list wrapper as window resizes.
        window.addEventListener('resize', () => {
            this.updateListHeight(true);
        });
    },
    updated() {
        this.addPaginationEventListeners();
        this.updatePagination();
        this.updateListHeight(false);
        cardClickProxy();
    },
    methods: {
        toggleAriaHide() {
            this.ariaHide = !this.ariaHide;
        },
        toggleVisibleFilters() {
            this.showingAllFilters = !this.showingAllFilters;
            const max = 3;

            if (this.showingAllFilters) {
                this.listFilters.map((filter) => {
                    filter.isShowing = true;
                    return filter;
                });
            } else {
                this.listFilters.slice(max, this.listFilters.length).map((filter) => {
                    filter.isShowing = false;
                    return filter;
                });
            }
        },
        resetToPreviousQuery() {
            // Get querystring for this list from local storage
            const currentPageUrl = this.getCurrentPageUrl();
            const queryKey = `${currentPageUrl}${this.listName}-querystring`;
            const prevQuerystring = localStorage.getItem(queryKey);
            const pageNumber = parseInt(this.getParameterByName('page', prevQuerystring), 10) || 0;
            this.pauseApiCall = true;

            const filteredList =
                // Map over list filters, adding  an `item` key for all of them
                this.listFilters
                    .map((el) => ({
                        filterkey: el.filterkey,
                        item: this.getParameterByName(el.filterkey, prevQuerystring),
                    }))

                    // Filter out any results where `item` key is null
                    .filter((el) => el.item != null);

            // Loop over the elements, then toggle the filters
            if (filteredList.length > 0) {
                filteredList.forEach((filter, i) => {
                    Array.prototype.forEach.call(this.$children, (el, j) => {
                        // if its the last item
                        if (i === filteredList.length - 1 && j === this.$children.length - 1) {
                            // Update pagination, unpause api and reload query
                            this.updateQueryPagination(prevQuerystring, pageNumber);
                            this.pauseApiCall = false;
                            this.loadHTML(prevQuerystring);
                        }

                        // for each item, toggle the filter
                        if (typeof el.toggleFilter === 'function' && el.filterkey === filter.filterkey) {
                            const itemsArr = filter.item.split(',');
                            el.toggleFilter(itemsArr);
                        }
                    });
                });
            } else {
                // update pagination if no filters
                this.pauseApiCall = false;
                this.updateQueryPagination(prevQuerystring, pageNumber);
            }
        },
        updateQueryPagination(prevQuerystring, pageNumber) {
            if (prevQuerystring && pageNumber > 0 && this.$refs.paginate) {
                this.$refs.paginate.selected = pageNumber - 1;
                this.paginateClicked(pageNumber);
            }
        },
        updateFilters() {
            // All filters being applied.
            let allCurrentFilters = [];

            // get the applied filters from vs-list-filters child components.
            Array.prototype.forEach.call(this.$children, (el) => {
                if (typeof el.getCurrentFilters === 'function') {
                    // get current filters.
                    const vsListFilters = el.getCurrentFilters();

                    // add filters to overall array of filters.
                    allCurrentFilters = allCurrentFilters.concat(vsListFilters);
                }
            });
            // update current filters for vs-list.
            this.currentFilters = allCurrentFilters;

            // set current page.
            this.currentPage = 0;

            // reset pagination.
            if (this.$refs.paginate) {
                this.$refs.paginate.selected = 0;
            }

            // update the list.
            this.updateList();
        },
        removeFilter(filter) {
            // call removeFilter on each child component vs-list-filter.
            Array.prototype.forEach.call(this.$children, (el) => {
                if (typeof el.getCurrentFilters === 'function') {
                    // remove filter (if it exists).
                    el.removeFilter(filter);
                }
            });
        },
        updateList() {
            // parameters for url.
            const params = {};

            // Loop through the current filters and create a params object to represent the parameters for the URL request.
            Array.prototype.forEach.call(this.currentFilters, (filter) => {
                // if the filterkey doesn't exist and a new array with the filter.key, otherwise push it into the existing array.
                if (!params[filter.filterkey]) {
                    params[filter.filterkey] = [filter.key];
                } else {
                    params[filter.filterkey].push(filter.key);
                }
            });

            // API's base URL.
            let querystring = '';

            // Loop through params object and create api querystring.
            Object.keys(params).forEach((key) => {
                querystring = querystring.concat(`&${key.toString()}=${params[key].join(',')}`);
            });

            // Create a query string for downloading all filtered events.
            this.downloadQueryString = querystring.replace('&', '');

            // add the additional querystrings.
            querystring = querystring.concat('&page=', this.currentPage, '&pageSize=', this.pageSize);

            // Append a default query string.
            if (this.apiAppendQuerystring) {
                querystring = querystring.concat('&', this.apiAppendQuerystring);
            }

            // load list HTML for params.
            this.loadHTML(querystring);
        },
        updatePagination() {
            // get the list DOM element.
            const list = this.$el.querySelector('[data-component-list]');

            // if the list doesn't exist, return.
            if (!list) {
                return;
            }

            // get the list settings as JSON.
            const listSettings = JSON.parse(list.getAttribute('data-component-list'));

            // update the total pages.
            this.totalPages = listSettings.totalPages;
        },
        addPaginationEventListeners() {
            // get pagination element.
            const pagination = this.$el.querySelector('[data-component-pagination]');

            // do nothing if the pagination element doesn't exist.
            if (!pagination) {
                return;
            }

            // add click event listener.
            pagination.addEventListener('click', (e) => {
                if (e.target.hasAttribute('data-pagination-link')) {
                    this.loadHTML(e.target.getAttribute('data-pagination-link'));
                }
            });
        },
        paginateClicked(pageNumber) {
            // change the current page.
            this.currentPage = pageNumber;

            // update the list.
            this.updateList();
        },
        loadHTML(querystring) {
            if (this.pauseApiCall) {
                return;
            }

            let formattedQueryString;

            // get params if it's a fully qualified URL.
            if (querystring.indexOf('?') > 0) {
                formattedQueryString = querystring.substring(querystring.indexOf('?') + 1);
            } else {
                formattedQueryString = querystring;
            }

            // set the current querystring in localstorage
            const currentPageUrl = this.getCurrentPageUrl();
            localStorage.setItem(`${currentPageUrl}${this.listName}-querystring`, formattedQueryString);

            // API's URL.
            const api = `${this.api}?${formattedQueryString}`;

            // get the list HTML from the API
            // eslint-disable-next-line no-undef
            axios.get(api).then((response) => {
                // inject the response.data as it is already HTML.
                this.listItemsHTML = response.data;

                // hide original slot list items.
                this.showSlotListItems = false;

                // check if no results received.
                if (response.data.indexOf('data-component-list') !== -1) {
                    this.noResults = false;
                } else {
                    this.noResults = true;
                }
            });

            // scroll the window to the top of the list.
            this.scrollWindowToTopOfList();
        },
        downloadFilteredList(e) {
            e.preventDefault();

            // Create the API query URL.
            let downloadApi = `${this.api}?${this.downloadQueryString}`;
            downloadApi += this.downloadQueryString ? '&' : '';
            downloadApi += 'page=0&pageSize=1000&pagination=false';

            // Download current or past events.
            downloadApi += this.apiAppendQuerystring.includes('hidePastEvents')
                ? (downloadApi += '&hidePastEvents=true')
                : (downloadApi += '&hideCurrentEvents=true');

            this.getEventsList(downloadApi);
        },
        getEventsList(downloadApi) {
            // eslint-disable-next-line no-undef
            axios.get(downloadApi).then((response) => {
                this.createCsvContent(response.data);
            });
        },
        createCsvContent(eventsList) {
            const newDiv = document.createElement('div');
            newDiv.innerHTML = eventsList;

            const rows = [['Date', 'Title', 'Location', 'Summary', 'Link']];

            // Scrape the eventsList HTML to create the CSV content.
            const cards = newDiv.querySelectorAll('.card');
            cards.forEach((card) => {
                const eventDate = card.querySelector('.card__link__content__date').textContent.replace(/when/gi, '');
                const eventTitle = card.querySelector('.card__link__content__title').textContent;
                const eventLocation = card.querySelector('.card__link__content__location').textContent.replace(/where/gi, '');
                const eventSummary = card.querySelector('.card__link__content__summary').textContent.replace(/visit\ssite/gi, '');
                let eventLink = '';

                if (card.querySelector('a.card__link')) {
                    eventLink = card.querySelector('a.card__link').href;
                }

                let newRow = [eventDate, eventTitle, eventLocation, eventSummary, eventLink];

                // Tidy up each column - remove commas, extra spaces, etc.
                newRow = newRow.map((item) => item.replace(/,/g, '').replace(/\s\s/g, '').replace(/&amp;/g, '&').replace(/\n/g, '').trim());

                rows.push(newRow);
            });

            this.createLink(rows);
        },
        createLink(rows) {
            // Create the CSV file.
            const csvContent = rows.map((e) => e.join(',')).join('\n');
            const blob = new Blob([`\uFEFF${csvContent}`], {
                type: 'text/csv;charset=utf-8',
            });

            // Download the CSV file.
            if (navigator.msSaveBlob) {
                // Download if on IE11.
                navigator.msSaveBlob(blob, `${this.labels.downloadFilename}.csv`);
            } else {
                // Create the CSV download link.
                const csvUrl = URL.createObjectURL(blob);

                // Create a new link element, set the href and click it to download the CSV.
                const newLink = document.createElement('a');
                newLink.href = encodeURI(csvUrl);
                newLink.download = `${this.labels.downloadFilename}.csv`;
                newLink.addEventListener('click', () => {
                    newLink.parentNode.removeChild(newLink);
                });
                document.body.appendChild(newLink);

                newLink.click();
            }
        },
        updateListHeight(disableTransition) {
            // check if list wrapper exists.
            if (typeof this.$refs.listItemsWrapper === 'undefined') {
                return;
            }

            // disable/enable transitions.
            if (disableTransition) {
                this.$refs.listItemsWrapper.classList.add('vs-list__wrapper--transition-disabled');
            } else {
                this.$refs.listItemsWrapper.classList.remove('vs-list__wrapper--transition-disabled');
            }

            // set height of list.
            this.listHeight = `${this.$refs.listItemsWrapperInner.offsetHeight}px`;
        },
        getCurrentPageUrl() {
            return window.location.href;
        },
        scrollWindowToTopOfList() {
            if (this.$el) {
                // Check if list has a parent (e.g tabs) as otherwise the offset will always be 0
                const listTop = this.$el.offsetTop !== 0 ? this.$el.offsetTop : this.$el.offsetParent.offsetTop;

                // animate scroll of the webpage back to the top of the list.
                setTimeout(() => {
                    window.scroll({
                        top: listTop - 20,
                        left: 0,
                        behavior: 'smooth',
                    });
                }, 150);
            }
        },
        getParameterByName(name, url) {
            let formattedUrl;
            if (!url) {
                formattedUrl = window.location.href;
            }

            const formattedName = name.replace(/[[\]]/g, '\\$&');

            const regex = new RegExp(`[?&]${formattedName}(=([^&#]*)|&|#|$)`);
            const results = regex.exec(formattedUrl);
            if (!results) return null;
            if (!results[2]) return '';

            return decodeURIComponent(results[2].replace(/\+/g, ' '));
        },
        removeLocalStorageQuery() {
            if (typeof window.localStorage !== 'undefined') {
                const currentPageUrl = this.getCurrentPageUrl();
                const queryKey = `${currentPageUrl}${this.listName}-querystring`;
                localStorage.removeItem(queryKey);
            }
        },
    },
};
</script>

<style lang="scss">
@import '../../styles/global/variables/_vs-colors';
@import '../../styles/global/variables/_vs-font-size';
@import '~bootstrap/scss/functions';
@import '~bootstrap/scss/variables';
@import '~bootstrap/scss/mixins';

/**
 * List
 */

$vs-list-item-enter: 500ms;
$vs-list-item-enter-step: 75ms;

@keyframes vs-list-items-enter {
    0% {
        opacity: 0;
        transform: translateY(10px) scale3d(0.95, 0.95, 0.95);
    }

    100% {
        opacity: 1;
        transform: translateY(0) scale3d(1, 1, 1);
    }
}

.vs-list {
    @supports (animation: vs-list-items-enter) {
        .card {
            opacity: 0;
            animation: vs-list-items-enter $vs-list-item-enter forwards;
            animation-delay: $vs-list-item-enter-step * 12;
            transform: scale3d(1, 1, 1);

            @for $i from 1 to 12 {
                &:nth-child(#{$i}) {
                    animation-delay: $vs-list-item-enter-step * $i;
                }
                $i: $i + 1;
            }
        }
    }

    &__current-filters {
        display: flex;
        font-size: vs-font-size(xxs);
        justify-content: space-between;

        &__list {
            max-width: 80%;
        }

        > span {
            display: inline-block;
            padding: calc(0.33em + 2px) 0.5em calc(0.33em + 2px) 0;
            margin-right: 4px;
            margin-bottom: 4px;
        }
    }

    &__wrapper {
        transition: height 350ms ease-in-out;

        &--transition-disabled {
            transition: none;
        }
    }

    &__no-results {
        margin-bottom: 3em;
        padding: 3em;
        background: rgba(vs-colors(gray-light), 0.075);
        border-radius: $border-radius;
    }

    @media print {
        display: none;
    }
}

/**
 * Filters
 */

.vs-list-filter {
    clear: left;
    display: inline-block;
    float: left;

    @include media-breakpoint-up(md) {
        clear: none;
        float: none;
    }

    &__list {
        opacity: 0;
        position: relative;
        transform: translateZ(0) scale3d(0.75, 0.75, 0.75);
        transform-origin: top left;
        transition:
            opacity 150ms,
            transform 300ms cubic-bezier(0.175, 0.885, 0.32, 1.275);
        visibility: hidden;
        z-index: $zindex-dropdown;

        &--visible {
            opacity: 1;
            transform: translateZ(0) scale3d(1, 1, 1);
            visibility: visible;
        }

        &__arrow {
            border-color: transparent transparent vs-colors(gray-xlight) transparent;
            border-style: solid;
            border-width: 0 15px 20px 15px;
            display: block;
            height: 0;
            margin-left: -15px;
            position: absolute;
            top: 1px;
            left: 50%;
            width: 0;
            z-index: 2;

            &::after {
                border-style: solid;
                border-width: 0 14px 18px 14px;
                border-color: transparent transparent white transparent;
                content: ' ';
                height: 0;
                position: absolute;
                top: 2px;
                left: -14px;
                width: 0;
            }
        }

        ul,
        li {
            @include list-unstyled;
        }

        ul {
            border: 1px solid vs-colors(gray-xlight);
            border-bottom: 1px solid $gray-300;
            border-radius: $border-radius-lg;
            box-shadow: 0 3px 7px rgba(black, 0.16);
            display: block;
            max-width: 92vw;
            overflow: hidden;
            position: absolute;
            top: 20px;
            left: 0;
            user-select: none;
            width: 20em;
            z-index: 1;
        }

        button {
            background: white;
            border: 0px;
            border-bottom: 0px;
            color: vs-colors(gray-mid);
            cursor: pointer;
            display: block;
            font-size: vs-font-size(xxs);
            padding: 0.5em 2.5em;
            position: relative;
            text-align: left;
            width: 100%;

            &:hover {
                background: darken(vs-colors(gray-xxlight), 2%);
                color: vs-colors(black);
            }

            &:focus {
                background: vs-colors(gray-xxlight);
                outline: none;
            }

            .icon {
                color: vs-colors(gray-light);
                height: 1em;
                line-height: 1;
                margin: auto;
                position: absolute;
                top: 0;
                right: 0.66em;
                bottom: 0;
                left: auto;
                width: 1em;
            }
        }
    }

    &__active {
        display: inline-block;

        button {
            @supports (white-space: nowrap) {
                max-width: 12em;
                overflow: hidden;
                text-overflow: ellipsis;
                white-space: nowrap;
            }
        }
    }
}
</style>
