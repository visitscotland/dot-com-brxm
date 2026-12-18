
// Test the search template.
describe('search', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site/search')
    })

    /**
     * Resource Bundle Errors
     */

    test('Page does not contain freemarker resource bundle error message(s)', async () => {
        const pageContent = await page.content()

        expect(pageContent).not.toMatch(/\?\?\?/)
    })

    test('Search exists', async () => {
        const search =  await page.$('[data-test="search"]')

        expect(search).toBeTruthy()
    })

    test('Search title exists', async () => {
        const searchTitle =  await page.$('[data-test="search-title"]')

        expect(searchTitle).toBeTruthy()
    })

    test('Search for a document', async () => {
        await page.type('[data-test="search-input"]', 'title')
        await page.click('[data-test="search-button"]')
        await page.waitForSelector('[data-test="searc-result"]')
        const firstResult = await page.$('[data-test="searc-result"]')

        expect(firstResult).toBeTruthy()
    })

})