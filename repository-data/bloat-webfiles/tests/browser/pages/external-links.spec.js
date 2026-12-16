
// Test external links component.
describe('External Links', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site/test-components')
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
     * Title
     */

    test('External links exists', async () => {
        const externalLinks = await page.waitForSelector('[data-test="external-links"]', { visible: true })

        expect(externalLinks).toBeTruthy()
    })

    test('External has title', async () => {
        const externalLinksTitle = await page.waitForSelector('[data-test="external-links-title"]', { visible: true })

        expect(externalLinksTitle).toBeTruthy()
    })

})
