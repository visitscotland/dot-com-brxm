// Test the basics of key benefits
describe('Key benefits', () => {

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

    test('key benefits list is visible', async () => {
        const keyBenefits = await page.$('[data-test="key-benefits-list"]')
        expect(keyBenefits).toBeTruthy()
    })

    test('key benefits list title is visible', async () => {
        const keyBenefitsHeading = await page.$('[data-test="key-benefits-list-heading"]')
        expect(keyBenefitsHeading).toBeTruthy()
    })
})
