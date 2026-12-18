
describe('Downloads', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site/test/standardarticle/_dev-testing/test-standard-article')
    })

    afterAll(async () => {
        await page.close()
    })

    test('The page does not contain freemarker resource bundle error message(s)', async () => {
        const pageContent = await page.content()

        expect(pageContent).not.toMatch(/\?\?\?/)
    })

    test('Download is visible', async () => {
        const el = await page.$('[data-test="download"')
        expect(el).toBeTruthy()
    })

    test('Download title is visible', async () => {
        const el = await page.$('[data-test="download-title"')
        expect(el).toBeTruthy()
    })

    test('Download date is visible', async () => {
        const el = await page.$('[data-test="download-date"')
        expect(el).toBeTruthy()
    })

    test('Download description is visible', async () => {
        const el = await page.$('[data-test="download-description"')
        expect(el).toBeTruthy()
    })

    test('Download button is visible', async () => {
        const el = await page.$('a[data-test="download-button"')
        expect(el).toBeTruthy()
    })

})
