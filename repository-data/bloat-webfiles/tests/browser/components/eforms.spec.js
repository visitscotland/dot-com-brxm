describe('Eforms', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()
        await page.goto(global.__BASEURL__ + '/site/test-form/')
    })

    afterAll(async () => {
        await page.close()
    })

    test('Does not contain freemarker resource bundle error message(s)', async () => {
        const pageContent = await page.content()
        expect(pageContent).not.toMatch(/\?\?\?/)
    })

    test('Form is visible', async () => {
        const form = await page.waitForSelector('[data-test="eform"]', { visible: true })
        expect(form).toBeTruthy()
    })

    test('Submit button is visible', async () => {
        const submitButton = await page.waitForSelector('[data-test="eform"] button[type="submit"]', { visible: true })
        expect(submitButton).toBeTruthy()
    })

})
