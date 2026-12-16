function setMobileMenuHeight() {
    // Set the mobile menu height based on the height of the device.
    const mobileMenu = document.querySelector('.mobile-nav-bar #mobile-nav');
    const siteHeaderHeight = document.querySelector('.site-header').offsetHeight;
    const externalMenuHeight = document.querySelector('.site-menu-org').offsetHeight;
    const deviceHeight = window.innerHeight;

    mobileMenu.style.height = `${deviceHeight - (siteHeaderHeight + externalMenuHeight)}px`;
}

// Get the last menu item for each menu level
const mainNavLinks = document.querySelectorAll('.mobile-nav-bar .main-nav__link');
const lastMainNavLink = mainNavLinks[mainNavLinks.length - 1];
const secondNavLinks = document.querySelectorAll('.mobile-nav-bar .second-nav__link');
const lastSecondNavLink = secondNavLinks[secondNavLinks.length - 1];
const thirdNavLinks = document.querySelectorAll('.mobile-nav-bar .third-nav__link');
const lastThirdNavLink = thirdNavLinks[thirdNavLinks.length - 1];

// Set the first focusable navigation element (menu button) and the initial last focusable menu element.
const firstFocusableElement = document.querySelector('button.button-menu');
let lastFocusableElement = lastMainNavLink;

// Trap focus within the open mobile menu.
function trapFocus(e) {
    const isTabPressed = e.key === 'Tab' || e.keycode === 9;
    const isEnterPressed = e.key === 'Enter' || e.keycode === 13;

    if (!isTabPressed && !isEnterPressed) {
        return;
    }

    // Reset the last focusable element when opening the sub-menu of the current last menu item.
    if (isEnterPressed && document.activeElement === lastFocusableElement) {
        if (e.target.dataset.mobileNavigationToggle === 'second-nav--show') {
            lastFocusableElement = lastSecondNavLink;
        } else if (e.target.dataset.mobileNavigationToggle === 'third-nav--show') {
            lastFocusableElement = lastThirdNavLink;
        }
        // Set the last focusable item to the last main menu link when closing a second level menu on the last main menu item.
    } else if (isEnterPressed && document.activeElement !== lastFocusableElement && document.activeElement === lastMainNavLink) {
        lastFocusableElement = lastMainNavLink;
        // Set the last focusable item to the last second menu link when closing a third level menu on the last second menu item.
    } else if (isEnterPressed && document.activeElement !== lastFocusableElement && document.activeElement === lastSecondNavLink) {
        lastFocusableElement = lastSecondNavLink;
    }

    // Tab through menu elements.
    if (isTabPressed) {
        // Pressing tab + shift on the first element loops round to the last element.
        if (e.shiftKey && document.activeElement === firstFocusableElement) {
            lastFocusableElement.focus();
            e.preventDefault();
            // Pressing tab on last element loops round to the first element.
        } else if (!e.shiftKey && document.activeElement === lastFocusableElement) {
            firstFocusableElement.focus();
            e.preventDefault();
        }
    }
}

document.addEventListener('DOMContentLoaded', () => {
    // menu button with hamburger
    const btnMenu = document.querySelector('[data-btn-menu]');

    // change hamburger class on click
    btnMenu.addEventListener(
        'click',
        (e) => {
            e.preventDefault();
            const hamburger = btnMenu.querySelector('.hamburger');

            const classlist = hamburger.classList;

            if (classlist.contains('is-active')) {
                hamburger.classList.remove('is-active');
            } else {
                hamburger.classList.add('is-active');
            }

            // button active toggle class
            const btnMenuToggleCLass = btnMenu.getAttribute('data-btn-menu-toggle-class');
            btnMenu.classList.toggle(btnMenuToggleCLass);

            // show menu
            const menuTarget = e.currentTarget.getAttribute('data-btn-menu');
            const menu = document.querySelector(menuTarget);
            const classToToggle = e.currentTarget.getAttribute('data-main-nav-toggle');

            // toggle class on target element
            if (menu.classList.contains(classToToggle)) {
                document.body.style.overflow = null;
                menu.classList.remove(classToToggle);
                document.removeEventListener('keydown', trapFocus);
                btnMenu.setAttribute('aria-expanded', false);
            } else {
                document.body.style.overflow = 'hidden';
                menu.classList.add(classToToggle);
                document.addEventListener('keydown', trapFocus);
                btnMenu.setAttribute('aria-expanded', true);
            }

            // Set the height of the mobile menu when it opens.
            setMobileMenuHeight();
        },
        false,
    );
});

// Update the mobile menu height when the screen size changes.
window.onresize = () => {
    setMobileMenuHeight();
};
