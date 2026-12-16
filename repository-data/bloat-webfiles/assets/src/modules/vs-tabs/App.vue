<template>
    <div
        class="vs-tabs"
        data-test="vs-tabs"
    >
        <BTabs
            :justified="true"
            :pills="true"
            :lazy="true"
            nav-wrapper-class="nav-wrapper"
        >
            <BTab
                v-for="tab in tabs"
                :key="tab.id"
                :title="tab.title"
                :button-id="tab.id + '-button'"
                :id="tab.id"
            >
                <slot :name="tab.slotName" />
            </BTab>
        </BTabs>
    </div>
</template>

<script>
import { BTabs, BTab } from 'bootstrap-vue';

export default {
    components: {
        BTabs,
        BTab,
    },
    props: {
        tabs: {
            type: Array,
            required: true,
        },
        defaultActiveTab: {
            type: String,
            required: true,
        },
    },
    data() {
        return {
            activeName: this.defaultActiveTab,
        };
    },
};
</script>

<style lang="scss">
@import '~bootstrap/scss/functions';
@import '~bootstrap/scss/variables';
@import '~bootstrap/scss/mixins';
@import '../../styles/global/variables/_vs-colors';
@import '../../styles/global/variables/vs-font-size';
@import '../../styles/global/variables/vs-margin';

.vs-tabs {
    .nav-wrapper {
        display: flex;
        justify-content: center;

        .nav {
            margin-bottom: vs-margin(sm);
            width: 100%;

            @include media-breakpoint-up(lg) {
                width: 66.66667%;
            }

            .nav-item {
                &:first-child .nav-link {
                    border-radius: 0.3rem 0 0 0.3rem;
                }

                &:last-child .nav-link {
                    border-radius: 0 0.3rem 0.3rem 0;
                }
            }

            .nav-link {
                color: $vs-bramble;
                border: 1px solid $vs-bramble;
                font-size: vs-font-size(sm);
                font-weight: 500;
                line-height: 40px;
                transition:
                    color 0.2s ease,
                    background-color 0.2s ease;

                &.active {
                    border-color: $vs-bramble;
                    color: $vs-snow;
                }

                &:hover[aria-selected='false'],
                &:focus[aria-selected='false'] {
                    color: $vs-snow;
                    background-color: $vs-grey-02;
                    border-color: $vs-grey-02;
                }
            }
        }
    }
}
</style>
