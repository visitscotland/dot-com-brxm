import AOS from 'aos';
import stickybits from 'stickybits';
import 'aos/src/sass/aos.scss';
import './scss/timeline.scss';

document.addEventListener('DOMContentLoaded', () => {
    /**
     *  Initialise AOS
     */
    AOS.init({
        duration: 500,
        easing: 'ease',
        once: false,
        anchorPlacement: 'top',
    });

    /**
     * Setup media queries and event listeners to update animations if screen size changed
     */
    const smMediaQuery = window.matchMedia('(max-width: 767.98px)');
    const mdMediaQuery = window.matchMedia('(min-width: 768px)');

    /**
     *  Lazyload images with refresh AOS
     */
    document.addEventListener('lazybeforeunveil', () => {
        AOS.refresh();
    });

    /**
     * Sticky nav initialise
     */
    stickybits('[data-position="sticky"]');

    function getLinkSection(link) {
        const linkId = link.href.split('#').length > 1 ? link.href.split('#')[1].replace(/[^a-zA-Z0-9]/g, '') : '';
        return document.querySelector(`[id="${linkId}"]`);
    }

    function isCurrentLink(link) {
        const section = getLinkSection(link);
        return section && section.offsetTop <= window.pageYOffset && section.offsetTop + section.offsetHeight > window.pageYOffset;
    }

    function getMainNavLinks() {
        return document.querySelectorAll('[data-decadeLink]');
    }

    function toggleCurrentLink() {
        const mainNavLinks = getMainNavLinks();
        mainNavLinks.forEach((link) => (isCurrentLink(link) ? link.classList.add('current') : link.classList.remove('current')));
    }

    function getTimelineSections() {
        return document.querySelectorAll('.vs-timeline__section');
    }

    function getEntries(section) {
        return section.getElementsByClassName('vs-timeline__content-list-item');
    }

    function setAnimation(entry, bodyAnimation, imgAnimation) {
        entry.querySelector('.vs-timeline__list-item-body').setAttribute('data-aos', bodyAnimation);
        entry.querySelector('.vs-timeline__media-wrapper').setAttribute('data-aos', imgAnimation);
    }

    // forEach method for nodes
    function forEach(array, callback, scope) {
        for (let i = 0; i < array.length; i++) {
            callback.call(scope, i, array[i]);
        }
    }

    function updateEntryAnimation(section, mediaQuery) {
        forEach(getEntries(section), (i, entry) => {
            switch (mediaQuery) {
                case 'mediumDisplay':
                    if (i % 2 === 0) {
                        setAnimation(entry, 'fade-left', 'fade-right');
                    } else {
                        setAnimation(entry, 'fade-right', 'fade-left');
                    }
                    break;
                case 'smallDisplay':
                    setAnimation(entry, 'fade-left', 'fade-left');
                    break;
                default:
                    break;
            }
        });
    }

    function updateAnimations(mediaQuery) {
        getTimelineSections().forEach((section) => {
            updateEntryAnimation(section, mediaQuery);
        });
    }

    /**
     * Add correct animation (AOS) attribute to element
     */
    // Update animation on small display so they all fade-left
    function updateSmallDisplayAnimations() {
        if (smMediaQuery.matches) {
            updateAnimations('smallDisplay');
        }
    }
    // Alternate animations on medium display
    function updateMediumDisplayAnimations() {
        if (mdMediaQuery.matches) {
            updateAnimations('mediumDisplay');
        }
    }

    /**
     * Update current link in nav on scroll
     */
    window.addEventListener('scroll', () => {
        toggleCurrentLink();
    });

    // Attach listener on state changes
    smMediaQuery.addListener(updateSmallDisplayAnimations);
    mdMediaQuery.addListener(updateMediumDisplayAnimations);

    // On page load, check size
    if (smMediaQuery.matches) {
        updateSmallDisplayAnimations();
    } else if (mdMediaQuery.matches) {
        updateMediumDisplayAnimations();
    }

    function isiOS() {
        return /^(iPhone|iPad|iPod)/.test(navigator.platform);
    }

    /**
     * Add class to body if it's an iOS device
     */
    if (isiOS()) {
        document.body.className = 'ios-device';
    }
});
