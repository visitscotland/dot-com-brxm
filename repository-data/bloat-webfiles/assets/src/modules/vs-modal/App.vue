<template>
    <div class="vs-modal">
        <button
            type="text"
            @click="toggleModal"
            :class="buttonClass"
            :aria-label="buttonAriaLabel"
            :data-target="dataTarget"
            :data-test="dataTest"
        >
            <slot name="button-content" />
        </button>

        <BModal
            @change="toggleModal"
            v-model="sharedStore.newsletterModalVisible"
            v-if="!buttonOnly && modalType === 'newsletter'"
            hide-footer
            static
            centered
            id="newsletter-modal"
        >
            <slot name="modal-content" />
            <slot name="modal-footer" />
        </BModal>

        <BModal
            @change="toggleModal"
            v-model="sharedStore.downloadModalVisible"
            v-if="!buttonOnly && modalType === 'download'"
            hide-footer
            static
            centered
            id="download-modal"
        >
            <slot name="modal-content" />
            <slot name="modal-footer" />
        </BModal>
    </div>
</template>

<script>
import { BModal } from 'bootstrap-vue';
import store from '../../scripts/global/store';

export default {
    components: {
        BModal,
    },
    props: {
        buttonAriaLabel: {
            type: String,
            default: '',
        },
        buttonClass: {
            type: String,
            default: '',
        },
        dataTarget: {
            type: String,
            default: '',
        },
        dataTest: {
            type: String,
            default: '',
        },
        title: {
            type: String,
            default: '',
        },
        modalType: {
            type: String,
            required: true,
            default: '',
        },
        buttonOnly: {
            type: Boolean,
            default: false,
        },
    },
    data() {
        return {
            sharedStore: store.state,
        };
    },
    methods: {
        toggleModal() {
            console.log('toggle');
            if (this.modalType === 'newsletter') {
                store.toggleNewsletterModal();
            } else if (this.modalType === 'download') {
                store.toggleDownloadModal();
            }
        },
    },
};
</script>

<style lang="scss">
@import '~bootstrap/scss/functions';
@import '~bootstrap/scss/variables';
@import '~bootstrap/scss/mixins';
@import '../../styles/global/variables/_vs-colors';
@import '../../styles/global/variables/vs-padding';

.vs-modal {
    color: vs-colors(black);

    .modal-dialog {
        justify-content: center;
        max-width: 100%;
    }

    .modal-content {
        width: auto;
    }

    .modal-body {
        position: relative;

        .background-auto-wrapper {
            align-items: center;
            display: flex;
            flex-direction: column;
            justify-content: center;

            @include media-breakpoint-up(sm) {
                flex-direction: row;
            }
        }

        .modal-item {
            border-top: 1px solid vs-colors(gray-light);
            color: inherit;
            font-size: inherit;
            margin-bottom: 25px;
            max-width: 100%;
            padding: 30px 15px 0;
            position: relative;

            @include media-breakpoint-up(sm) {
                border-top: 0px;
                border-left: 1px solid vs-colors(gray-light);
                max-width: 340px;
                padding: 0 50px;
            }

            @include media-breakpoint-up(lg) {
                max-width: 465px;
            }

            &:nth-child(1) {
                border: 0px;
                padding-top: 0;
            }

            &__body {
                margin-bottom: 65px;

                img {
                    display: none;

                    @include media-breakpoint-up(sm) {
                        display: inline-block;
                        height: 175px;
                        margin-bottom: 1rem;
                        width: auto;
                    }

                    @media (max-height: 500px) {
                        display: none;
                    }
                }
            }

            &__footer {
                padding: 1rem 1rem 0;
                position: absolute;
                bottom: 0;
                left: 0;
                width: 100%;

                @include media-breakpoint-up(sm) {
                    padding: 0;
                }

                a.newsletter-btn {
                    padding: 0.5em 2em;
                }
            }
        }
    }

    .modal-footer {
        a {
            color: vs-colors(pink);

            &:hover {
                color: vs-colors(black);
            }
        }
    }
}
</style>
