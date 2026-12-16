export default function submitAndDownload() {
    let recaptchaSolved = false;
    let allRequiredInputsFilled = false;
    let emailFormatValid = false;
    const emailFormat = /^([a-zA-Z0-9_.\-+%])+@(([a-zA-Z0-9-])+\.)+([a-zA-Z0-9]{2,4})+$/;
    const submitButton = document.querySelector('.js-submit-and-download');
    const contentForm = document.querySelector('.js-climate-action-plan-form');

    const triggerDownload = () => {
        if (!submitButton.disabled) {
            const path = submitButton.getAttribute('data-downloadFile');
            const downloadName = path.split('/').pop();
            const link = document.createElement('a');
            link.download = downloadName;
            link.href = path;
            link.click();
        }
    };

    submitButton.addEventListener('click', triggerDownload);

    const canSubmit = () => {
        if (allRequiredInputsFilled && recaptchaSolved && emailFormatValid) {
            submitButton.disabled = false;
        } else {
            submitButton.disabled = true;
        }
    };

    const toggleRequiredFieldsFilled = () => {
        allRequiredInputsFilled = [...contentForm.querySelectorAll('[required]')].every((i) => i.value);
        emailFormatValid = emailFormat.test(contentForm.querySelector('#email').value);
    };

    contentForm.addEventListener('keyup', (e) => {
        if (e.target.tagName === 'INPUT') {
            toggleRequiredFieldsFilled();
            canSubmit();
        }
    });
    document.addEventListener('recaptcha-completed', () => {
        recaptchaSolved = true;
        toggleRequiredFieldsFilled();
        canSubmit();
    });
}
