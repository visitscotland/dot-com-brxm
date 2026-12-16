<template>
    <div
        class="vs-gallery"
        data-test="vs-gallery"
    >
        <slot />
    </div>
</template>

<script>
import Vue from 'vue';

const { default: PhotoSwipe } = await import(
    /* webpackChunkName: "modules/photoswipe" */
    'photoswipe'
);
const { default: PhotoSwipeUIDefault } = await import(
    /* webpackChunkName: "modules/photoswipe-ui-default" */
    'photoswipe/dist/photoswipe-ui-default'
);

export default {
    mounted() {
        // if the photoswipe HTML hasn't been added to the DOM, then add it.
        if (!document.getElementById('#vs-gallery-pswp')) {
            this.insertPhotoSwipeHTML();
        }

        // add click event listener to items.
        this.$el.addEventListener(
            'click',
            (e) => {
                e.preventDefault();

                // initialise PhotoSwipe when an item is clicked.
                if (this.itemIsClickable(e.target)) {
                    // set the gallery item target
                    const galleryItem = e.target.hasAttribute('data-photoswipe-item') ? e.target : e.target.parentElement;
                    const galleryWrapper = e.target.closest('.vs-gallery');

                    if (galleryWrapper) {
                        // get the clicked gallery item index
                        const clickedItemIndex = Array.prototype.indexOf.call(galleryWrapper.children, galleryItem);

                        // initialise PhotoSwipe.
                        this.initPhotoSwipe(clickedItemIndex);
                    }
                }
            },
            false,
        );
    },
    methods: {
        insertPhotoSwipeHTML() {
            document.getElementsByTagName('body')[0].insertAdjacentHTML(
                'beforeend',
                `
                    <div id="vs-gallery-pswp" class="pswp" tabindex="-1" role="dialog" aria-hidden="true">
                        <div class="pswp__bg"></div>
                        <div class="pswp__scroll-wrap">
                            <div class="pswp__container">
                                <div class="pswp__item"></div>
                                <div class="pswp__item"></div>
                                <div class="pswp__item"></div>
                            </div>
                            <div class="pswp__ui pswp__ui--hidden">
                                <div class="pswp__top-bar">
                                    <button class="pswp__button pswp__button--close" title="Close (Esc)" data-photo-swipe-btn-close>
                                    </button>
                                    <div class="pswp__preloader">
                                        <div class="pswp__preloader__icn">
                                            <div class="pswp__preloader__cut">
                                                <div class="pswp__preloader__donut"></div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="pswp__counter"></div>
                                <button class="pswp__button pswp__button--arrow--left" title="Previous (arrow left)">
                                    <i class="icon icon-arrow-left"></i>
                                </button>
                                <button class="pswp__button pswp__button--arrow--right" title="Next (arrow right)">
                                    <i class="icon icon-arrow-right"></i>
                                </button>
                                <div class="pswp__caption">
                                    <div class="text-center">
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                `,
            );
        },
        initPhotoSwipe(itemIndex) {
            // photoswipe items.
            const photoSwipeItems = [];

            // gallery items
            const galleryItems = this.$el.querySelectorAll('[data-photoswipe-item]');

            // loop through galleryItems.
            for (let i = 0; i < galleryItems.length; i++) {
                // get image data and parse as JSON.
                const itemSettings = JSON.parse(galleryItems[i].getAttribute('data-photoswipe-item'));

                // add to PhotoSwipe items.
                photoSwipeItems.push(itemSettings);
            }

            // new PhotoSwipe instance.
            const gallery = new PhotoSwipe(
                document.querySelector('#vs-gallery-pswp'),
                PhotoSwipeUIDefault,
                photoSwipeItems,
                // options
                {
                    history: false,
                    index: itemIndex,
                    showHideOpacity: true,
                    closeOnScroll: false,
                    zoomEl: false,
                    maxSpreadZoom: 1,
                    getDoubleTapZoom(isMouseClick, item) {
                        return item.initialZoomLevel;
                    },
                    pinchToClose: false,
                    getThumbBoundsFn: (index) => {
                        // gallery image element.
                        const thumbnail = this.$el.querySelectorAll('[data-photoswipe-item]')[index];

                        // page scroll position.
                        const pageYScroll = window.pageYOffset || document.documentElement.scrollTop;

                        // get bounding rectangle.
                        const rect = thumbnail.getBoundingClientRect();

                        // return clicked item's dimensions and position.
                        return {
                            x: rect.left,
                            y: rect.top + pageYScroll,
                            w: rect.width,
                        };
                    },
                    isClickableElement: (el) => el.tagName === 'A' || el.tagName === 'BUTTON' || el.tagName === 'INPUT',
                },
            );

            // gettingData event fires each time PhotoSwipe retrieves image source & size
            gallery.listen('gettingData', (index, item) => {
                // if the item is a video, then set HTML and exit.
                if (item.video.length > 0) {
                    const title = item.videoTitle ? `title="${item.videoTitle}"` : '';

                    item.html = `<vs-video-player data-vue="vs-video-player" url="${item.video}" ${title} type="gallery"></vs-video-player>`;
                    item.title = '';
                    return;
                }

                // size key to be set dependent on viewport width.
                let sizeKey;

                // window width.
                const windowWidth = window.innerWidth;

                // Find out if current images need to be changed
                if (windowWidth < 720) {
                    sizeKey = 'sm';
                } else if (windowWidth >= 720 && windowWidth < 1280) {
                    sizeKey = 'md';
                } else if (windowWidth >= 1280 && windowWidth < 1920) {
                    sizeKey = 'lg';
                } else if (windowWidth >= 1920) {
                    sizeKey = 'xl';
                }

                // set the item's src, width and height.
                item.src = item.images[sizeKey].src;
                item.w = item.images[sizeKey].w;
                item.h = item.images[sizeKey].h;
            });

            // photoswipe item changed/opened.
            gallery.listen('afterChange', () => {
                // check for vs-video-player in the current item.
                const vsVideoPlayer = gallery.currItem.container.querySelectorAll('[data-vue="vs-video-player"]');

                // if the vs-video-player exists, and does not already contain .plyr instance, then run Vue.
                if (
                    gallery.currItem.container.querySelectorAll('[data-vue="vs-video-player"]').length > 0 &&
                    gallery.currItem.container.querySelectorAll('.plyr').length === 0
                ) {
                    const { VsVideoPlayer } = window;

                    // new video player.
                    // eslint-disable-next-line no-new
                    new Vue({
                        el: vsVideoPlayer[0],
                        components: { VsVideoPlayer },
                    });
                } else {
                    // pause all video players in Photoswipe modal.
                    Array.prototype.forEach.call(gallery.container.querySelectorAll('[data-vue="vs-video-player"]'), (el) => {
                        el.dispatchEvent(new CustomEvent('vs-video-player-pause'));
                    });
                }
            });

            // photoswipe closed.
            gallery.listen('close', () => {
                // pause all video players in Photoswipe modal.
                Array.prototype.forEach.call(gallery.container.querySelectorAll('[data-vue="vs-video-player"]'), (el) => {
                    el.dispatchEvent(new CustomEvent('vs-video-player-pause'));
                });
            });

            // initialise PhotoSwipe.
            gallery.init();
        },
        itemIsClickable(clickedItem) {
            if (clickedItem.hasAttribute('data-photoswipe-item') || clickedItem.hasAttribute('data-caption')) {
                return true;
            }

            return false;
        },
    },
};
</script>

<style lang="scss">
@import '~bootstrap/scss/functions';
@import '~bootstrap/scss/variables';
@import '~bootstrap/scss/mixins';
@import './scss/photoswipe';

// mixin for widths with flex layout.
@mixin vs-gallery-item-width($percentage) {
    width: calc(#{$percentage} - #{$grid-gutter-width} * 0.33 * 2);
}

// mixin for grid layout.
@mixin vs-gallery-grid {
    display: grid;
    gap: $grid-gutter-width * 0.5;
    grid-template-columns: repeat(16, 1fr);
    grid-template-rows: repeat(8, 1fr);
    margin: 0;

    .vs-gallery__item {
        // resets
        margin: 0;
        width: auto;

        @include media-breakpoint-up(lg) {
            min-height: 150px;
        }

        @include media-breakpoint-up(xl) {
            min-height: 200px;
        }

        &::before {
            content: '';
            display: inline-block;
            min-height: 100px;
            padding-top: 50%;
            position: relative;
            width: 1px;
        }
    }
}

.vs-gallery {
    display: flex;
    flex-direction: row;
    flex-wrap: wrap;
    justify-content: flex-start;
    margin: 0 $grid-gutter-width * 0.33 * -1;

    &__item {
        background-position: 50% 50%;
        background-size: cover;
        cursor: pointer;
        margin: $grid-gutter-width * 0.33;
        position: relative;
        transition: all 350ms ease-in-out;
        width: 100%;

        &::before {
            content: '';
            display: block;
            height: auto;
            padding-top: 66%;
            position: relative;
            width: 1px;
        }

        figcaption,
        .credit {
            display: none;
        }

        &--video {
            &::after {
                background: url(../../images/components/gallery/icon-play.svg) no-repeat 50% 50%;
                background-size: cover;
                content: '';
                display: block;
                height: 50px;
                margin: auto;
                position: absolute;
                top: 0;
                right: 0;
                bottom: 0;
                left: 0;
                width: 50px;
            }
        }

        span {
            background: rgba(black, 0.5);
            color: vs-colors(white);
            font-size: 0.9rem;
            overflow: hidden;
            padding: 0.6rem;
            position: absolute;
            bottom: 0;
            left: 0;
            text-overflow: ellipsis;
            white-space: nowrap;
            width: 100%;
        }

        &:focus,
        &:hover {
            box-shadow: 0 3px 7px rgba(vs-colors(black), 0.3);
            filter: grayscale(50%);
            opacity: 0.8;
        }
    }

    /**
    * Flex Layout (default)
    */

    &--1 {
        .vs-gallery__item {
            width: 100%;

            @include media-breakpoint-up(md) {
                margin-right: auto;
                margin-left: auto;
                width: 50%;
            }
        }
    }

    &--2 {
        .vs-gallery__item {
            @include vs-gallery-item-width(50%);
        }
    }

    &--3 {
        .vs-gallery__item {
            @include vs-gallery-item-width(50%);

            @include media-breakpoint-down(sm) {
                &:first-child {
                    width: 100%;
                }
            }

            @include media-breakpoint-up(md) {
                @include vs-gallery-item-width(33.33%);
            }
        }
    }

    &--4 {
        .vs-gallery__item {
            @include vs-gallery-item-width(50%);

            @include media-breakpoint-up(lg) {
                @include vs-gallery-item-width(25%);
            }
        }
    }

    &--5 {
        .vs-gallery__item {
            @include vs-gallery-item-width(50%);

            @include media-breakpoint-down(md) {
                &:first-child {
                    width: 100%;
                }
            }

            @include media-breakpoint-up(lg) {
                @include vs-gallery-item-width(20%);
            }
        }
    }

    &--6 {
        .vs-gallery__item {
            @include vs-gallery-item-width(50%);

            @include media-breakpoint-up(md) {
                @include vs-gallery-item-width(33.33%);
            }
        }
    }

    &--7 {
        .vs-gallery__item {
            @include vs-gallery-item-width(50%);

            @include media-breakpoint-down(sm) {
                &:first-child {
                    width: 100%;
                }
            }

            @include media-breakpoint-up(md) {
                @include vs-gallery-item-width(33.33%);
            }
        }
    }

    &--8 {
        .vs-gallery__item {
            @include vs-gallery-item-width(50%);

            @include media-breakpoint-up(lg) {
                @include vs-gallery-item-width(25%);
            }
        }
    }

    &--9 {
        .vs-gallery__item {
            width: calc(50% - #{$grid-gutter-width} * 0.33 * 2);

            @include media-breakpoint-down(sm) {
                &:first-child {
                    width: 100%;
                }
            }

            @include media-breakpoint-up(md) {
                @include vs-gallery-item-width(33.33%);
            }
        }
    }

    &--10 {
        .vs-gallery__item {
            width: calc(50% - #{$grid-gutter-width} * 0.33 * 2);

            @include media-breakpoint-up(md) {
                @include vs-gallery-item-width(20%);
            }
        }
    }

    /**
    * Grid Layout for particular numbers of items.
    */

    @supports (display: grid) {
        &--5 {
            @include media-breakpoint-up(md) {
                @include vs-gallery-grid;

                .vs-gallery__item {
                    &:nth-child(1) {
                        grid-column: 1 / 6;
                        grid-row: 1 / 5;
                    }

                    &:nth-child(2) {
                        grid-column: 6 / 11;
                        grid-row: 1 / 5;
                    }

                    &:nth-child(3) {
                        grid-column: 1 / 6;
                        grid-row: 5 / 9;
                    }

                    &:nth-child(4) {
                        grid-column: 6 / 11;
                        grid-row: 5 / 9;
                    }

                    &:nth-child(5) {
                        grid-column: 11 / 17;
                        grid-row: 1 / 9;
                    }
                }
            }
        }

        &--7 {
            @include media-breakpoint-up(md) {
                @include vs-gallery-grid;

                .vs-gallery__item {
                    &:nth-child(1) {
                        grid-column: 1 / 6;
                        grid-row: 1 / 5;
                    }

                    &:nth-child(2) {
                        grid-column: 6 / 11;
                        grid-row: 1 / 5;
                    }

                    &:nth-child(3) {
                        grid-column: 11 / 17;
                        grid-row: 1 / 6;
                    }

                    &:nth-child(4) {
                        grid-column: 1 / 6;
                        grid-row: 5 / 9;
                    }

                    &:nth-child(5) {
                        grid-column: 6 / 11;
                        grid-row: 5 / 9;
                    }

                    &:nth-child(6) {
                        grid-column: 11 / 14;
                        grid-row: 6 / 9;
                    }

                    &:nth-child(7) {
                        grid-column: 14 / 17;
                        grid-row: 6 / 9;
                    }
                }
            }
        }

        &--10 {
            @include media-breakpoint-up(md) {
                @include vs-gallery-grid;

                .vs-gallery__item {
                    &:nth-child(1) {
                        grid-column: 1 / 6;
                        grid-row: 1 / 5;
                    }

                    &:nth-child(2) {
                        grid-column: 6 / 11;
                        grid-row: 1 / 5;
                    }

                    &:nth-child(3) {
                        grid-column: 11 / 17;
                        grid-row: 1 / 6;
                    }

                    &:nth-child(4) {
                        grid-column: 1 / 6;
                        grid-row: 5 / 9;
                    }

                    &:nth-child(5) {
                        grid-column: 6 / 11;
                        grid-row: 5 / 9;
                    }

                    &:nth-child(6) {
                        grid-column: 11 / 14;
                        grid-row: 6 / 9;
                    }

                    &:nth-child(7) {
                        grid-column: 14 / 17;
                        grid-row: 6 / 9;
                    }

                    &:nth-child(8) {
                        grid-column: 1 / 6;
                        grid-row: 9 / 12;
                    }

                    &:nth-child(9) {
                        grid-column: 6 / 11;
                        grid-row: 9 / 12;
                    }

                    &:nth-child(10) {
                        grid-column: 11 / 17;
                        grid-row: 9 / 12;
                    }
                }
            }
        }
    }
}

@media print {
    .vs-gallery {
        display: none;
    }
}
</style>
