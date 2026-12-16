// Add/remove 'fixed' and 'visible' classes based on window scroll position.
export default function downloadPdfButton() {
    const downloadPdfBtn = document.querySelector('.download-pdf-btn');
    if (!downloadPdfBtn) return;

    // get footer's relative position and size.
    const footer = document.querySelector('#footer').getBoundingClientRect();

    // add/remove 'fixed' class.
    if (footer.top - window.innerHeight < 0) {
        downloadPdfBtn.classList.remove('download-pdf-btn--fixed');
    } else {
        downloadPdfBtn.classList.add('download-pdf-btn--fixed');
    }
}
