<template>
    <BCard
        no-body
        class="vs-accordion-item"
    >
        <BCardHeader class="vs-accordion-item__header p-0">
            <BButton
                block
                :class="visible ? 'not-collapsed' : 'collapsed'"
                :aria-expanded="visible ? 'true' : 'false'"
                :aria-controls="id"
                @click="toggle()"
                class="vs-accordion-item__title"
                role="tab"
            >
                <slot name="title" />
                <i class="icon icon-chevron-down" />
            </BButton>
        </BCardHeader>
        <BCollapse
            :id="id"
            role="tabpanel"
            :aria-expanded="visible ? 'true' : 'false'"
            v-model="visible"
            class="vs-accordion-item__content"
        >
            <BCardBody class="vs-accordion-item__body">
                <slot name="body" />
            </BCardBody>
        </BCollapse>
    </BCard>
</template>

<script>
import { BCard, BCardHeader, BCardBody, BButton, BCollapse } from 'bootstrap-vue';

export default {
    name: 'VsAccordionItem',
    components: {
        BCard,
        BCardHeader,
        BCardBody,
        BButton,
        BCollapse,
    },
    props: {
        id: {
            type: String,
            required: true,
            default: undefined,
        },
    },
    data() {
        return {
            visible: false,
        };
    },
    methods: {
        // Toggle the accordion and adjust number of open accordions.
        // The number of open accordions sets the open all/close all button text.
        toggle() {
            if (!this.visible) {
                this.open();
                this.$parent.increaseOpenAccordions();
            } else {
                this.close();
                this.$parent.decreaseOpenAccordions();
            }
        },
        // Open the accordion.
        open() {
            this.visible = true;
        },
        // Close the accordion.
        close() {
            this.visible = false;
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
@import '../../../styles/global/variables/_vs-margin';
@import '../../../styles/global/variables/_vs-padding';

.vs-accordion-item {
    flex-direction: column;
    margin-bottom: vs-margin(xs);
    padding: 0;

    &__title {
        align-items: center;
        background-color: vs-colors(gray-xxlight);
        border: 0;
        color: $vs-black-01;
        display: flex;
        font-size: vs-font-size(sm);
        font-weight: 600;
        justify-content: space-between;
        line-height: 1;
        min-height: 60px;
        padding: vs-padding(xs) vs-padding(xs) vs-padding(xs) vs-padding(sm);
        position: relative;
        text-align: left;

        @include media-breakpoint-up(sm) {
            font-size: vs-font-size(md);
            padding: vs-padding(sm) vs-padding(xs) vs-padding(sm) vs-padding(sm);
        }

        @include media-breakpoint-up(lg) {
            font-size: vs-font-size(lg);
            min-height: 80px;
        }

        &:active,
        &:focus,
        &:hover {
            background-color: vs-colors(gray-xxlight) !important;
            box-shadow: none;
            color: $vs-bramble !important;
        }

        &:focus,
        &:active:focus {
            box-shadow: none !important;
            z-index: 2;
        }

        &:focus-visible {
            box-shadow: none;
            outline: 2px solid vs-colors(black);
        }

        .icon {
            color: $vs-bramble;
            margin-left: vs-margin(xs);

            @include media-breakpoint-up(sm) {
                margin-left: vs-margin(sm);
            }
        }

        &.not-collapsed {
            .icon {
                transform: rotate(180deg);
            }
        }
    }

    &__title,
    &__title .icon,
    &__content {
        transition:
            height 0.4s ease,
            transform 0.4s ease;
    }

    &__title:before,
    &__content:before {
        background-color: $vs-bramble;
        content: '';
        height: calc(100% - 20px);
        position: absolute;
        top: 10px;
        left: 10px;
        transition: height 0.2s ease;
        width: 8px;
    }

    &__title.not-collapsed:before {
        height: 100%;
    }

    &__content {
        background-color: vs-colors(gray-xxlight);
        overflow: hidden;
        position: relative;

        &:before {
            height: 100%;
            top: -10px;
        }
    }

    &__body {
        padding: vs-padding(xs) 0 vs-padding(xs) vs-padding(sm);

        @include media-breakpoint-up(md) {
            padding-right: vs-padding(sm);
            padding-left: 20px;
        }
    }
}
</style>
