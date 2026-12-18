// Test the basics of key statistics
describe('Key statistics', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site/test-components')
    })

    afterAll(async () => {
        await page.close()
    })

    test('The page does not contain freemarker resource bundle error message(s)', async () => {
        const pageContent = await page.content()

        expect(pageContent).not.toMatch(/\?\?\?/)
    })

    test('key statistics list is visible', async () => {
        const keyStatistics = await page.$('[data-test="key-statistics"]')
        expect(keyStatistics).toBeTruthy()
    })

    test('key statistics list title is visible', async () => {
        const keyStatisticsHeading = await page.$('[data-test="key-statistics-heading"]')
        expect(keyStatisticsHeading).toBeTruthy()
    })
})
