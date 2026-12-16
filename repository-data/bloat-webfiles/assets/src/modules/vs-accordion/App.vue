<template>
    <div
        class="vs-accordion"
        role="tablist"
    >
        <div class="vs-accordion__toggle">
            <BButton
                class="button button--link"
                @click="toggleAll"
                v-if="numberOfAccordions > 1"
                role="tab"
            >
                {{ toggleAllButtonText }}
            </BButton>
        </div>

        <slot />
    </div>
</template>

<script>
import { BButton } from 'bootstrap-vue';

export default {
    name: 'VsAccordion',
    components: {
        BButton,
    },
    props: {
        numberOfAccordions: {
            type: Number,
            required: true,
            default: 0,
        },
        labels: {
            type: Object,
            required: true,
            default: undefined,
        },
    },
    data() {
        return {
            toggleAllButtonText: '',
            openAccordions: 0,
        };
    },
    watch: {
        // Change button label if all accordions are open/closed.
        openAccordions() {
            if (this.openAccordions === this.numberOfAccordions) {
                this.toggleAllButtonText = this.labels.closeAll;
            } else {
                this.toggleAllButtonText = this.labels.openAll;
            }
        },
    },
    mounted() {
        // Set initial button text.
        this.toggleAllButtonText = this.labels.openAll;
    },
    methods: {
        // Open / close all accordions in this group.
        toggleAll() {
            if (this.toggleAllButtonText === this.labels.openAll) {
                // Open all accordions.
                for (let i = 0; i < this.numberOfAccordions; i++) {
                    this.$root.$refs[`accordionItem-${i}`].open();
                }

                // All accordions open which will set the button text to "Close all".
                this.openAccordions = this.numberOfAccordions;
            } else {
                // Close all accordions.
                for (let i = 0; i < this.numberOfAccordions; i++) {
                    this.$root.$refs[`accordionItem-${i}`].close();
                }

                // All accordions closed which will set the button text to "Open all".
                this.openAccordions = 0;
            }
        },
        increaseOpenAccordions() {
            this.openAccordions += 1;
        },
        decreaseOpenAccordions() {
            this.openAccordions -= 1;
        },
    },
};
</script>

<style lang="scss" scoped>
@import '~bootstrap/scss/functions';
@import '~bootstrap/scss/variables';
@import '~bootstrap/scss/mixins';
@import '../../styles/global/variables/_vs-colors';
@import '../../styles/global/variables/_vs-margin';

.vs-accordion__toggle {
    display: flex;
    justify-content: flex-end;
    margin-bottom: vs-margin(xs);

    .button {
        font-size: 1rem;
        padding-right: 0;

        &:active {
            background-color: transparent;
            border: 0;
            color: vs-colors(black);
        }
    }
}
</style>
