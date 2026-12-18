document.addEventListener('DOMContentLoaded', () => {
    // Elements for search form.
    const nav = document.getElementById('main-nav-bar');
    const buttonShow = document.getElementById('main-nav-bar__search-show');
    const buttonHide = document.getElementById('main-nav-bar__search-hide');
    const searchForm = document.getElementById('main-nav-bar__search-form');
    const searchFormInput = searchForm.querySelector('input[type="text"]');

    const showSearch = function () {
        searchForm.classList.add('main-nav-bar__search-form--show');
        searchFormInput.focus();
        nav.classList.add('main-nav-bar--hide');
    };

    const hideSearch = function () {
        searchForm.classList.remove('main-nav-bar__search-form--show');
        nav.classList.remove('main-nav-bar--hide');
    };

    // Button clicked to show the search form.
    buttonShow.addEventListener('click', (e) => {
        e.preventDefault();
        showSearch();
    });

    // Button clicked to close the search form.
    buttonHide.addEventListener('click', (e) => {
        e.preventDefault();
        hideSearch();
        buttonShow.focus();
    });

    // The user attempts to tab forward from the close button, closing the form and continuing
    // forward into the page
    buttonHide.addEventListener('keydown', (e) => {
        if (e.key === 'Tab' && !e.shiftKey) {
            e.preventDefault();
            hideSearch();
            buttonShow.focus();
        }
    });

    // The user attempts to tab backwards from the search field, closing the form and continuing
    // back into the menu
    buttonShow.addEventListener('keyup', (e) => {
        if (e.key === 'Tab' && e.shiftKey) {
            e.preventDefault();
            hideSearch();
            buttonShow.focus();
        }
    });

    // Esc key pressed
    searchFormInput.addEventListener('keyup', (e) => {
        if (e.keyCode === 27) {
            hideSearch();
            searchFormInput.value = '';
            buttonShow.focus();
        }
    });

    // Input lost focus
    searchFormInput.addEventListener('blur', () => {
        hideSearch();
        buttonShow.focus();
    });
});
