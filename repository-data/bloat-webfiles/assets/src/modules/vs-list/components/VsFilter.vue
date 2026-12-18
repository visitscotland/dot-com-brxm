<template>
    <div
        class="vs-list-filter"
        :data-test="`vs-list-filter-${filterkey}`"
        v-if="isShowing"
    >
        <button
            @click="showDropdown = !showDropdown"
            @keydown.tab.shift="closeDropdown"
            :aria-controls="filterkey"
            :aria-expanded="ariaExpanded"
            class="button button--dropdown button--icon-right"
            :id="`${filterkey}-filter`"
            type="button"
        >
            {{ label }}
            <i class="icon icon-chevron-down" />
        </button>

        <div
            :aria-labelledby="`${filterkey}-filter`"
            :class="['vs-list-filter__list', showDropdown ? 'vs-list-filter__list--visible' : '']"
            :id="filterkey"
            role="group"
        >
            <span
                id="vs-list-filter__count"
                class="vs-list-filter__count sr-only"
                aria-live="polite"
            >
                {{ items.length }} options found, {{ currentFilters.length }} selected
            </span>

            <div class="vs-list-filter__checkboxes">
                <fieldset>
                    <legend class="vs-list-filter__legend sr-only">
                        {{ filterkey }}
                    </legend>
                    <ul class="vs-list-filter__checkboxes__list">
                        <li
                            v-for="(item, index) in items"
                            :key="item.key"
                            class="vs-list-filter__checkboxes__item"
                        >
                            <input
                                type="checkbox"
                                :name="`${filterkey}[]`"
                                :id="`${filterkey}-${item.key}`"
                                :value="item.key"
                                class="vs-list-filter__checkboxes__checkbox"
                                aria-controls="vs-list__current-filters"
                                v-model="currentFilters"
                                @keydown.tab.exact="closeDropdown(index)"
                            />
                            <label
                                :for="`${filterkey}-${item.key}`"
                                class="vs-list-filter__checkboxes__label"
                            >
                                {{ item.label }}
                            </label>
                        </li>
                    </ul>
                </fieldset>
            </div>
        </div>
    </div>
</template>

<script>
export default {
    props: {
        label: {
            type: String,
            required: true,
        },
        filterkey: {
            type: String,
            required: true,
        },
        items: {
            type: Array,
            required: true,
        },
        showFilter: {
            type: Boolean,
            required: false,
            default: true,
        },
    },
    data() {
        return {
            showDropdown: false,
            ariaExpanded: 'false',
            currentFilters: [],
            isShowing: true,
        };
    },
    watch: {
        currentFilters() {
            // emit event to parent.
            this.$parent.$emit('filterschanged');
        },
    },
    mounted() {
        // trigger blur event for browsers that don't support it as 'normal' (ORG-313).
        const fnTriggerButtonBlur = (e) => {
            if (this.showDropdown && !this.$el.contains(e.target)) {
                this.buttonBlur();
            }
        };

        // trigger in Firefox.
        window.addEventListener('click', (e) => {
            fnTriggerButtonBlur(e);
        });

        // Close the dropdown when the escape key is pressed.
        window.addEventListener('keydown', (e) => {
            if ((e.key === 'Escape' || e.key === 'Esc') && this.showDropdown) {
                this.toggleDropdown();
            }
        });
    },
    methods: {
        getCurrentFilters() {
            // Array to store current filters.
            const currentFiltersAsObjects = [];

            // Loop through current filters and return objects for each.
            this.currentFilters.forEach((key) => {
                // Filter matching items prop.
                const matchedFilter = this.items.filter((item) => item.key === key)[0];

                // Add filter key to matched filter.
                matchedFilter.filterkey = this.filterkey;

                // Add to current filters array.
                currentFiltersAsObjects.push(matchedFilter);
            });

            return currentFiltersAsObjects;
        },
        toggleDropdown() {
            this.showDropdown = !this.showDropdown;
            this.ariaExpanded = this.ariaExpanded === 'true' ? 'false' : 'true';

            // Emit event to parent to aria-hidden the list items when the dropdown is open
            // This is a workaround as NVDA reads the content beneath the dropdown when it's open.
            this.$parent.$emit('toggledropdown');
        },
        closeDropdown(index) {
            // Close the dropdown if shift + tab on filter button or tab on last filter item.
            if (typeof index !== 'number' || index === this.items.length - 1) {
                this.showDropdown = false;
            }
        },
        toggleFilter(keys) {
            keys.forEach((key) => {
                if (this.currentFilters.includes(key)) {
                    this.currentFilters = this.currentFilters.filter((el) => el !== key);
                } else {
                    this.currentFilters.push(key);
                }
            });

            // emit event to parent.
            this.$parent.$emit('filterschanged');
        },
        removeFilter(filter) {
            // if the filterkey doesn't match, return.
            if (filter.filterkey !== this.filterkey) return;

            // Index of the key to be removed.
            const indexOfKey = this.currentFilters.indexOf(filter.key);

            // Remove the filter from the current filters.
            this.currentFilters.splice(indexOfKey, 1);

            // Emit event to parent.
            this.$parent.$emit('filterschanged');
        },
        buttonBlur() {
            // If the dropdown is hidden, do nothing.
            if (!this.showDropdown) return;

            // Determine whether one of the chechbox has focus.
            let buttonHasFocus = false;

            // Timeout to allow focus to change, then loop through all the checkboxes and check if any have focus.
            setTimeout(() => {
                // Loop through checkboxes.
                const checkboxes = this.$el.querySelectorAll('input.vs-list-filter__checkboxes__checkbox');

                checkboxes.forEach((checkbox) => {
                    if (checkbox === document.activeElement) {
                        buttonHasFocus = true;
                    }
                });

                // If none of the checkboxes have focus, hide the dropdown.
                if (!buttonHasFocus) {
                    this.toggleDropdown();
                }
            }, 50);
        },
        isCurrentFilter(filterkey) {
            if (!this.currentFilters.includes(filterkey)) return true;
            return false;
        },
    },
};
</script>

<style lang="scss" scoped>
@import '~bootstrap/scss/functions';
@import '~bootstrap/scss/variables';
@import '~bootstrap/scss/mixins';
@import '../../../styles/global/variables/_vs-colors';
@import '../../../styles/global/variables/_vs-font-size';
@import '../../../styles/global/variables/_vs-padding';

.vs-list-filter {
    clear: left;
    display: inline-block;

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
    }

    &__checkboxes {
        &__list,
        &__item {
            @include list-unstyled;
        }

        &__list {
            background-color: vs-colors(white);
            border: 1px solid vs-colors(gray-xlight);
            border-bottom: 1px solid $gray-300;
            border-radius: $border-radius-lg;
            box-shadow: 0 3px 7px rgba(black, 0.16);
            display: block;
            max-width: 92vw;
            padding: vs-padding(xxs) 0;
            position: absolute;
            top: 20px;
            left: 0;
            user-select: none;
            width: 20em;
            z-index: 1;

            &::before,
            &::after {
                bottom: 100%;
                border: solid transparent;
                content: '';
                height: 0;
                position: absolute;
                left: 25%;
                width: 0;
            }

            &::before {
                border-bottom-color: vs-colors(gray-xlight);
                border-width: 21px;
                margin-left: -21px;
            }

            &::after {
                border-bottom-color: vs-colors(white);
                border-width: 19px;
                margin-left: -19px;
            }
        }

        &__item {
            background-color: vs-colors(white);
            border: 0;
            border-bottom: 0;
            color: vs-colors(gray-mid);
            cursor: pointer;
            display: block;
            position: relative;
            text-align: left;
            width: 100%;
        }

        &__checkbox {
            cursor: pointer;
            height: 44px;
            margin: 0;
            opacity: 0;
            position: absolute;
            top: -2px;
            left: -10px;
            width: 44px;
            z-index: 1;
        }

        &__label {
            cursor: pointer;
            display: inline-block;
            margin-top: -2px;
            margin-bottom: 0;
            padding: 10px vs-padding(sm) 10px vs-padding(md);
            width: 100%;

            &::before {
                background: transparent;
                border: 2px solid vs-colors(gray-mid);
                border-radius: $border-radius-lg;
                box-sizing: border-box;
                content: '';
                height: 18px;
                position: absolute;
                top: 11px;
                left: 18px;
                width: 18px;
            }

            &::after {
                background: transparent;
                border: solid;
                border-top-color: transparent;
                border-width: 0 0 3px 3px;
                box-sizing: border-box;
                content: '';
                height: 6px;
                opacity: 0;
                position: absolute;
                top: 16px;
                left: 22px;
                transform: rotate(-45deg);
                width: 11px;
            }
        }

        &__checkbox:checked + .vs-list-filter__checkboxes__label::after {
            opacity: 1;
        }

        &__item:hover,
        &__checkbox:focus + {
            .vs-list-filter__checkboxes__label::before,
            .vs-list-filter__checkboxes__label::after {
                border-color: vs-colors(pink);
            }

            .vs-list-filter__checkboxes__label {
                background-color: vs-colors(gray-xlight);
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

    @include media-breakpoint-up(md) {
        clear: none;
        float: none;
    }
}
</style>
