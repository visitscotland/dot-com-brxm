describe('Download Link Picker component', () => {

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

    test('Download Link Picker is visible', async () => {
        const el = await page.$('[data-test="download-link-picker"]')
        expect(el).toBeTruthy()
    })

    test('Download Link Picker has 4 download links', async () => {
        const el = await page.$$('[data-test="download-link-picker"] [data-test="download"]')
        expect(el.length).toEqual(4)
    })
})
