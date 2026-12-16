export default function toggleBannerCredit() {
    document.querySelectorAll('.banner').forEach((banner) => {
        const creditDetails = document.querySelector('.banner__credit__details');

        if (!creditDetails) return;

        creditDetails.addEventListener('click', (e) => {
            e.preventDefault();

            banner.classList.toggle('banner--show-credit');
        });
    });
}
