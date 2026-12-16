// Back to the top link.
const backToTopLink = document.querySelector('[data-back-to-top]');

function togglePosition() {
    // Show the link if the window has scrolled more that 1/3.
    if (window.pageYOffset > window.innerHeight / 3) {
        backToTopLink.classList.add('back-to-top--show');
    } else {
        backToTopLink.classList.remove('back-to-top--show');
    }

    // Get the footer's relative position and size.
    const footer = document.querySelector('#footer').getBoundingClientRect();

    // Add/remove the 'fixed' class.
    if (footer.top - window.innerHeight + 100 < 0) {
        backToTopLink.classList.remove('back-to-top--fixed');
    } else {
        backToTopLink.classList.add('back-to-top--fixed');
    }
}

export default function backToTop() {
    // Set the visibility and position of the button.
    togglePosition();

    // Scroll to the top of the page when the button is clicked.
    backToTopLink.addEventListener('click', (e) => {
        e.preventDefault();

        window.scroll({
            top: 0,
            left: 0,
            behavior: 'smooth',
        });
    });
}
