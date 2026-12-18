function toggleClass(element, className) {
    // toggle link class to active
    if (element.classList.contains(className)) {
        element.classList.remove(className);
    } else {
        element.classList.add(className);
    }
}

// Check if the desktop or mobile menu is visible.
function getDeviceType() {
    const desktopMenu = document.querySelector('.site-header__container nav');
    const mobileMenu = document.querySelector('.site-header__container .button-menu');

    return desktopMenu.offsetHeight <= 0 && mobileMenu.offsetHeight > 0 ? 'mobile' : 'desktop';
}

// When a menu opens or closes, toggle the aria status for it
function toggleAriaExpanded(targetNav, opening) {
    const button = targetNav.querySelector('.main-nav__link');

    if (opening) {
        button.setAttribute('aria-expanded', true);
    } else {
        button.setAttribute('aria-expanded', false);
    }
}

document.addEventListener('DOMContentLoaded', () => {
    const deviceType = getDeviceType();
    const toggleMainNavigation = document.querySelectorAll('[data-main-nav-hover]');
    const toggleMainNavigationInMobile = document.querySelectorAll('[data-main-navigation-toggle]');
    let previousTarget = false;
    let focusId = null;
    let blurId = null;

    // loop through each navigation link and bind click event.
    toggleMainNavigation.forEach((toggleCurrentNav) => {
        const toggleMainNavigationClass = toggleCurrentNav.getAttribute('data-main-nav-hover');
        let times = 0;

        if (deviceType === 'desktop') {
            toggleCurrentNav.addEventListener('keydown', (e) => {
                if (
                    toggleCurrentNav.classList.contains('main-nav__item--with-children') &&
                    e.target.classList.contains('main-nav__link') &&
                    e.key === 'Enter'
                ) {
                    e.preventDefault();

                    if (times === 0) {
                        times++;
                        toggleClass(toggleCurrentNav, toggleMainNavigationClass);
                        toggleAriaExpanded(toggleCurrentNav, TextTrackCueList);

                        // Close the menu if the escape key is pressed.
                        document.addEventListener('keydown', (event) => {
                            if (event.key === 'Escape' || event.key === 'Esc') {
                                toggleCurrentNav.classList.remove(toggleMainNavigationClass);
                                toggleAriaExpanded(toggleCurrentNav, false);
                                times = 0;
                            }
                        });

                        document.addEventListener('click', () => {
                            toggleCurrentNav.classList.remove(toggleMainNavigationClass);
                            toggleAriaExpanded(toggleCurrentNav, false);
                            times = 0;
                        });
                    } else {
                        toggleCurrentNav.classList.remove(toggleMainNavigationClass);
                        toggleAriaExpanded(toggleCurrentNav, false);
                        times = 0;
                    }
                }
            });

            toggleCurrentNav.addEventListener(
                'blur',
                () => {
                    if (toggleCurrentNav.id !== blurId) {
                        blurId = toggleCurrentNav.id;
                    }
                },
                true,
            );

            toggleCurrentNav.addEventListener(
                'focus',
                () => {
                    focusId = toggleCurrentNav.id;
                    if (blurId && focusId !== blurId) {
                        times = 0;
                        if (document.getElementById(blurId).classList.contains(toggleMainNavigationClass)) {
                            document.getElementById(blurId).classList.remove(toggleMainNavigationClass);
                        }
                    }
                },
                true,
            );

            // Close any menus opened using the keyboard when hovering over with the mouse.
            // This is to avoid menus opening on top of each other.
            toggleCurrentNav.addEventListener('mouseover', (e) => {
                if (e.target.classList.contains('main-nav__link')) {
                    toggleMainNavigation.forEach((navItem) => {
                        navItem.classList.remove('main-nav__item--hover');
                    });
                }

                toggleAriaExpanded(toggleCurrentNav, true);
            });

            toggleCurrentNav.addEventListener('mouseout', () => {
                toggleAriaExpanded(toggleCurrentNav, false);
            });
        }
    });

    if (deviceType === 'mobile') {
        // loop through each navigation link and bind click event.
        toggleMainNavigationInMobile.forEach((toggleCurrentNavInMobile) => {
            toggleCurrentNavInMobile.addEventListener('click', (e) => {
                // if its touch device show dropdown menu in first click and open link in second click
                if (!previousTarget === e.currentTarget.href) {
                    previousTarget = e.currentTarget.href;
                    e.preventDefault();
                }
            });
        });
    }
});
