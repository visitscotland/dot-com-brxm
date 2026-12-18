import Macy from 'macy';

document.addEventListener('DOMContentLoaded', () => {
    // masonry elements.
    const masonryElements = document.querySelectorAll('[data-vs-masonry]');

    // loop through each button and bind click event.
    Array.prototype.forEach.call(masonryElements, (el, i) => {
        // create a unique id for the element.
        const elementId = `vs-masonry--${i}`;

        // set a unique id for the element.
        el.setAttribute('id', elementId);

        // setup macy.js
        Macy({
            container: `#${elementId}`,
            trueOrder: false,
            waitForImages: false,
            margin: 24,
            columns: 4,
            breakAt: {
                1600: 4,
                1200: 3,
                992: 2,
                600: 1,
            },
        });
    });
});
