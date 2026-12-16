
describe('Content Blocks: Quote', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()
        await page.goto(global.__BASEURL__ + '/site/test/standardarticle/_dev-testing/test-content-block---quote')
    })

    afterAll(async () => {
        await page.close()
    })

    test('Quote content block is visible', async () => {
        const quote = await page.waitForSelector('[data-test="content-block-quote"]', { visible: true })
        expect(quote).toBeTruthy()
    })

    test('Quote content block has a <blockquote> element', async () => {
        const quoteBlockquote = await page.waitForSelector('[data-test="content-block-quote"] blockquote', { visible: true })
        expect(quoteBlockquote).toBeTruthy()
    })

    test('Quote content block has a <cite> element', async () => {
        const quoteCite = await page.waitForSelector('[data-test="content-block-quote"] blockquote cite', { visible: true })
        expect(quoteCite).toBeTruthy()
    })

})
