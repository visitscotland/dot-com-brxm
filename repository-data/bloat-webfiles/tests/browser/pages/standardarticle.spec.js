describe('Standard Article', () => {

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

    test('Share links are visible', async () => {

        const share = await page.waitForSelector('[data-test="share"]')

        expect(share).toBeTruthy()
    })

})
