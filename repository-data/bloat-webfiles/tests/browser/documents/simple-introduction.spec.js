describe('Simple Introduction', () => {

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

    test('Simple introduction title is visible', async () => {
        const el = await page.$('[data-test="simple-content-title"]')
        expect(el).toBeTruthy()
    })

    test('Simple introduction body is visible', async () => {
        const el = await page.$('[data-test="simple-content-body"]')
        expect(el).toBeTruthy()
    })

})
