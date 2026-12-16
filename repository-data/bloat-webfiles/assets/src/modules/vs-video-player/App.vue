<template>
    <div :class="['vs-video-player', orientation === 'Portrait' ? ' vs-video-player--vertical' : '']">
        <div class="wrapper-video embed-responsive embed-responsive-16by9">
            <iframe
                class="player embed-responsive-item"
                v-if="cookieManagerLoaded && requiredCookiesAllowed"
                :src="iframeUrl"
                allowfullscreen
                :title="videoTitle"
                :height="height"
                :width="width"
            />
            <div
                class="iframe-fallback"
                v-if="!(cookieManagerLoaded && requiredCookiesAllowed)"
            >
                <i class="icon icon-warning" />
                <div class="iframe-fallback__message text-center">
                    <p>Video not working due to cookies settings</p>
                    <button
                        @click="showCookieSettings"
                        @keydown.prevent.enter="showCookieSettings"
                    >
                        Manage Cookie Settings
                    </button>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
export default {
    name: 'VsVideoPlayer',
    props: {
        url: {
            default: '#',
            type: String,
        },
        type: {
            default: 'standalone',
            type: String,
        },
        title: {
            default: 'Embedded video',
            type: String,
        },
        orientation: {
            default: 'Landscape',
            type: String,
        },
    },
    data() {
        return {
            video: {
                type: null,
                id: null,
            },
            iframeUrl: '',
            height: 490,
            width: 870,
            portraitHeight: 551,
            portraitWidth: 311,
            requiredCookies: [1],
            requiredCookiesAllowed: false,
            cookieManagerLoaded: false,
        };
    },
    computed: {
        // Check if the title prop is empty.
        videoTitle() {
            return this.title || 'Embedded video';
        },
    },
    created() {
        // Strip out any additonal url parameters.
        const url = this.url.split('&')[0];

        if (/youtube\.com/g.test(url)) {
            // youtube.com
            this.video.type = 'youtube';
            this.video.id = url.substring(url.indexOf('?v=') + 3);
            this.iframeUrl = `https://www.youtube.com/embed/${this.video.id}`;
        } else if (/youtu\.be/g.test(url)) {
            // yout.be
            this.video.type = 'youtube';
            this.video.id = url.substring(url.indexOf('youtu.be') + 9);
            this.iframeUrl = `https://www.youtube.com/embed/${this.video.id}`;
        } else if (/vimeo\.com/g.test(url)) {
            // vimeo.com
            this.video.type = 'vimeo';
            this.video.id = url.substring(url.indexOf('vimeo.com/') + 10);
            this.iframeUrl = `https://player.vimeo.com/video/${this.video.id}`;
        }

        if (this.orientation === 'Portrait') {
            this.height = this.portraitHeight;
            this.width = this.portraitWidth;
        }
    },
    mounted() {
        window.addEventListener('cookieManagerLoaded', () => {
            this.managerLoaded();
        });

        window.addEventListener('cookiesUpdated', () => {
            this.cookiesUpdated();
        });

        if (this.type === 'gallery' && typeof CookieControl !== 'undefined') {
            this.cookieManagerLoaded = true;

            this.cookiesUpdated();
        }
    },
    methods: {
        showCookieSettings() {
            if (typeof CookieControl !== 'undefined') {
                // eslint-disable-next-line no-undef
                CookieControl.open();
            }
        },
        managerLoaded() {
            this.cookieManagerLoaded = true;
        },
        cookiesUpdated() {
            let allowed = false;

            if (typeof CookieControl !== 'undefined') {
                allowed = this.requiredCookies.every(
                    // eslint-disable-next-line no-undef
                    (category) => CookieControl && CookieControl.getCategoryConsent(category) !== false,
                );
            }

            this.requiredCookiesAllowed = allowed;
        },
    },
};
</script>

<style lang="scss" scoped>
@import '~bootstrap/scss/functions';
@import '~bootstrap/scss/variables';
@import '~bootstrap/scss/mixins';
@import '../../styles/global/variables/_vs-colors';

.vs-video-player {
    line-height: 1.7;
    margin: auto;
    max-width: 1400px;
    min-width: 200px;
    position: relative;
    text-shadow: none;

    // Vertical videos
    &--vertical {
        .embed-responsive {
            &-16by9::before {
                padding-top: 177.25%;
            }
        }
    }
}

.wrapper-video {
    iframe {
        border: 0;
        height: 100%;
        position: absolute;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        width: 100%;
    }
}

/**
* Video Player
*/

.video-player {
    &__player {
        background: vs-colors(gray-xxlight);
        display: block;
        padding-bottom: 56.25%;
        width: 100%;
    }

    &__button {
        background: none;
        border: 0;
        color: vs-colors(pink);
        cursor: pointer;
        display: block;
        margin-bottom: 0.5em;
        padding: 0;
        text-align: right;
        width: 100%;

        &:focus,
        &:hover {
            color: vs-colors(black);
            outline: none;
        }

        .icon {
            display: inline-block;
            transform: rotate(-45deg);
            transition: all 250ms;

            &--video-player-transcript-show {
                transform: rotate(0deg);
            }
        }
    }
}

.video-player-transcript-enter-active {
    animation: video-player-transcript 350ms;
}

.video-player-transcript-leave-active {
    animation: video-player-transcript 500ms reverse;
}
</style>
