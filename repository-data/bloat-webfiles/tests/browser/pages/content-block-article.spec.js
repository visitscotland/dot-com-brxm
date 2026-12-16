// Test the standard article
describe('Content Blocks: Article', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()
        await page.goto(global.__BASEURL__ + '/site/test/standardarticle/_dev-testing/test-content-block---article')
    })

    afterAll(async () => {
        await page.close()
    })

    /**
     * Article
     */

    test('Article content block is visible', async () => {
        const article = await page.waitForSelector('[data-test="content-block-article"]', { visible: true })
        expect(article).toBeTruthy()
    })

    test('Article content block has heading', async () => {
        const articleHeading = await page.waitForSelector('[data-test="content-block-article"] h2[data-test="content-block-article-heading"]', { visible: true })
        expect(articleHeading).toBeTruthy()
    })

    test('Article content block has body', async () => {
        const articleBody = await page.waitForSelector('[data-test="content-block-article"] [data-test="content-block-article-body"]', { visible: true })
        expect(articleBody).toBeTruthy()
    })

})
