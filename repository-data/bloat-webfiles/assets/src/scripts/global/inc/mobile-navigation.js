function toggleClass(element, className) {
    // toggle link class to active
    if (element.classList.contains(className)) {
        element.classList.remove(className);

        // Closed all third level menus when closing a second level menu.
        const thirdOpen = element.querySelectorAll('.third-nav--show');
        thirdOpen.forEach((el) => {
            el.classList.remove('third-nav--show');
            const icon = el.parentNode.querySelector('.icon');
            icon.classList.remove('active');
        });
    } else {
        element.classList.add(className);
    }
}

document.addEventListener('DOMContentLoaded', () => {
    // toggle buttons.
    const toggleNavgationList = document.querySelectorAll('[data-mobile-navigation-toggle]');

    // loop through each button and bind click event.
    toggleNavgationList.forEach((toggleCurrentNav) => {
        toggleCurrentNav.addEventListener(
            'click',
            (e) => {
                e.preventDefault();

                // class to be toggled
                const classToToggle = e.currentTarget.getAttribute('data-mobile-navigation-toggle');

                // target element
                const target = document.querySelector(e.currentTarget.getAttribute('href'));
                // toggle class on target element
                toggleClass(target, classToToggle);

                if (target.classList.contains(classToToggle)) {
                    e.currentTarget.setAttribute('aria-expanded', true);
                } else {
                    e.currentTarget.setAttribute('aria-expanded', false);
                }

                // toggle icons
                const icon = toggleCurrentNav.getElementsByTagName('I')[0];
                icon.classList.toggle('active');
            },
            false,
        );
    });

    // Check if element is visible.
    function isVisible(el) {
        return el.offsetWidth > 0 && el.offsetHeight > 0;
    }

    // Reduced the height of the mobile navbar when the user starts scrolling.
    function reduceMenu() {
        const siteHeader = document.querySelector('.site-header');
        const mobileMenuButton = document.querySelector('.button-menu');

        if ((document.body.scrollTop > 85 || document.documentElement.scrollTop > 85) && isVisible(mobileMenuButton)) {
            siteHeader.classList.add('header--reduced');
        } else {
            siteHeader.classList.remove('header--reduced');
        }
    }

    window.onscroll = () => reduceMenu();
});
