const devices = require('puppeteer/DeviceDescriptors')

// Test the news document template.
describe('News Document', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site/test/news/2018/01/test-news-item')
    })

    afterAll(async () => {
        await page.close()
    })

    /**
     * Resource Bundle Errors
     */

    test('Page does not contain freemarker resource bundle error message(s)', async () => {
        const pageContent = await page.content()

        expect(pageContent).not.toMatch(/\?\?\?/)
    })

    /**
     * Page Banner
     */

    test('Banner is visible', async () => {
        const banner = await page.waitForSelector('[data-test="page-banner"]', { visible: true })

        expect(banner).toBeTruthy()
    })

    test('Banner title is visible and is an h1', async () => {
        const bannerTitle = await page.waitForSelector('h1[data-test="page-banner-title"]', { visible: true })

        expect(bannerTitle).toBeTruthy()
    })

    test('Banner image description is visible', async () => {
        const description = await page.waitForSelector('[data-test="page-banner-description"]', { visible: true })

        expect(description).toBeTruthy()
    })

    test('Banner image credit is visible', async () => {
        const credit = await page.waitForSelector('[data-test="page-banner-credit"]', { visible: true })

        expect(credit).toBeTruthy()
    })

    /**
     * Page Header
     */

    // test('Title is visible', async () => {
    //     await page.emulate(devices['iPad Pro landscape'])

    //     const title = await page.waitForSelector('[data-test="page-header-title"]', { visible: true })

    //     expect(title).toBeTruthy()
    // })

    test('Date is visible', async () => {
        await page.emulate(devices['iPad Pro landscape'])

        const date = await page.waitForSelector('[data-test="page-header-date"]', { visible: true })

        expect(date).toBeTruthy()
    })

    test('Share links are visible', async () => {

        const share = await page.waitForSelector('[data-test="share"]')

        expect(share).toBeTruthy()
    })

    /**
     * Page Content Blocks
     */

    test('Article content block is visible', async () => {
        await page.emulate(devices['iPad Pro landscape'])

        const article = await page.waitForSelector('[data-test="content-block-article"]', { visible: true })

        expect(article).toBeTruthy()
    })

    test('Image content block is visible', async () => {
        await page.emulate(devices['iPad Pro landscape'])

        const image = await page.waitForSelector('[data-test="content-block-image"]', { visible: true })

        expect(image).toBeTruthy()
    })

    test('Quote content block is visible', async () => {
        await page.emulate(devices['iPad Pro landscape'])

        const quote = await page.waitForSelector('[data-test="content-block-quote"]', { visible: true })

        expect(quote).toBeTruthy()
    })

    /**
     * Page Footer
     */

    // test('Region meta is visible', async () => {
    //     await page.emulate(devices['iPad Pro landscape'])

    //     const region = await page.waitForSelector('[data-test="meta-region"]', { visible: true })

    //     expect(region).toBeTruthy()
    // })

    // test('Categories meta is visible', async () => {
    //     await page.emulate(devices['iPad Pro landscape'])

    //     const categories = await page.waitForSelector('[data-test="meta-categories"]', { visible: true })

    //     expect(categories).toBeTruthy()
    // })

    /**
     * Page Contact
     */

    test('Contact is visible', async () => {
        await page.emulate(devices['iPad Pro landscape'])

        const contact = await page.waitForSelector('[data-test="page-contact"]', { visible: true })

        expect(contact).toBeTruthy()
    })

    /**
     * Related Links
     */

    test('Related Links are visible', async () => {
        await page.emulate(devices['iPad Pro landscape'])

        const relatedDocuments = await page.waitForSelector('[data-test="page-related-documents"]', { visible: true })

        expect(relatedDocuments).toBeTruthy()
    })

})
