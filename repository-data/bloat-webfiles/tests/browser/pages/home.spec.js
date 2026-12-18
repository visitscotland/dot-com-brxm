
describe('Home Page', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site/')
    })

    afterAll(async () => {
        await page.close()
    })

    test('The page does not contain freemarker resource bundle error message(s)', async () => {
        const pageContent = await page.content()

        expect(pageContent).not.toMatch(/\?\?\?/)
    })

    test('The page document title is correct', async () => {
        const title = await page.title()

        expect(title).toContain('Home')
    })

    test('The corporate navigation is present', async () => {
        const nav = await page.$('.site-menu-org')

        expect(nav).toBeTruthy()
    })

    /**
     * Banner CTA: this the cta template for the banner component
     */

    test('Banner CTA is visible', async () => {
        const banner = await page.waitForSelector('[data-test="banner-cta"]', { visible: true })

        expect(banner).toBeTruthy()
    })

    test('Banner CTA title is visible', async () => {
        const banner = await page.waitForSelector('[data-test="banner-cta-title"]', { visible: true })

        expect(banner).toBeTruthy()
    })

    test('Banner CTA subheading is visible', async () => {
        const banner = await page.waitForSelector('[data-test="banner-cta-subheading"]', { visible: true })

        expect(banner).toBeTruthy()
    })

    test('Banner CTA content is visible', async () => {
        const banner = await page.waitForSelector('[data-test="banner-cta-content"]', { visible: true })

        expect(banner).toBeTruthy()
    })

    test('Banner CTA primary button is visible', async () => {
        const banner = await page.waitForSelector('[data-test="banner-cta-button-primary"]', { visible: true })

        expect(banner).toBeTruthy()
    })

    test('Banner CTA secondary button is visible', async () => {
        const banner = await page.waitForSelector('[data-test="banner-cta-button-secondary"]', { visible: true })

        expect(banner).toBeTruthy()
    })

})
