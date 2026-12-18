document.addEventListener('DOMContentLoaded', () => {
    // toggle buttons.
    const toggleButtons = document.querySelectorAll('[data-btn-toggle-class]');

    // loop through each button and bind click event.
    Array.prototype.forEach.call(toggleButtons, (toggleButton) => {
        toggleButton.addEventListener(
            'click',
            (e) => {
                e.preventDefault();
                // class to be toggled
                const classToToggle = e.currentTarget.getAttribute('data-btn-toggle-class');
                // target element
                const target = document.querySelector(e.currentTarget.getAttribute('href'));

                // toggle class on target element
                if (target.classList.contains(classToToggle)) {
                    target.classList.remove(classToToggle);
                } else {
                    target.classList.add(classToToggle);
                }
            },
            false,
        );
    });
});
