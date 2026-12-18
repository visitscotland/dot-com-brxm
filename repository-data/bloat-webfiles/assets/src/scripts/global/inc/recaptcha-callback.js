export default function recaptcha() {
    window.recaptchaCallback = function recaptchaCallback() {
        const captchaErr = document.getElementById('captcha-error');
        const errorFields = document.getElementsByClassName('eforms-field--error');
        const feedbackPanel = document.getElementById('feedbackPanel');
        // custom event is required for submit-and-download action
        document.dispatchEvent(new CustomEvent('recaptcha-completed'));
        // on recaptcha submit, hide error messages
        if (captchaErr) {
            captchaErr.style.display = 'none';

            if (errorFields.length === 0 && feedbackPanel) {
                feedbackPanel.style.display = 'none';
            }
        }
    };
}
