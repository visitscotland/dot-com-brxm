export default function cardClickProxy() {
    const cardLinks = document.querySelectorAll('.js-clickProxy');
    /* trigger click on mouse-up after small delay so that card content is selectable */
    let up;
    let down;

    cardLinks.forEach((cardLink) => {
        const link = cardLink.querySelector('a');
        cardLink.style.cursor = 'pointer'; /* don't set in CSS in case JS is not enabled */

        // Detect left mouse click down on card and start timer.
        cardLink.addEventListener('mousedown', (e) => {
            if (e.which === 1) {
                down = +new Date();
            }
        });

        // Detect left mouse click up and stop timer.
        cardLink.addEventListener('mouseup', (e) => {
            if (e.which === 1) {
                up = +new Date();
                if (up - down < 200) {
                    link.click();
                }
            }
        });
    });
}
