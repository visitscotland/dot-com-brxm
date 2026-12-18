// Calculate article read time on standard article pages.
export default function calcArticleReadTime() {
    const articleReadTimeSelector = document.querySelector('.article-read-time');

    // Check if read time is to be shown on the current page.
    if (articleReadTimeSelector) {
        // Get and clean article content.
        const articleContent = document
            .querySelector('article')!
            .textContent!.replace(/(\r\n|\n|\r)/gm, '')
            .replace(/\s{2,}/g, ' ')
            .trim();

        // Calculate read time.
        const articleWordCount = articleContent.split(' ').length;
        const wordsPerMinute = 200;
        const articleReadTime = Math.ceil(articleWordCount / wordsPerMinute);

        // Display read time.
        const articleMinutesSelector = document.querySelector('.article-read-time__minutes')!;
        articleMinutesSelector.textContent = `${articleReadTime}`;
    }
}
