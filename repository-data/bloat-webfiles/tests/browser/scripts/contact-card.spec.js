
// Test the contact card functionallity
describe('Contact card', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site/test/news/2018/01/test-news-item')
    })

    afterAll(async () => {
        await page.close()
    })

    test('The contact card details are visible', async () => {
        const contactDetails = await page.waitForSelector('[data-test="page-contact"]')

        expect(contactDetails).toBeTruthy()
    })

    test('The contact card image is visible', async () => {
        const contactDetailsImage = await page.waitForSelector('[data-test="page-contact-image"]')

        expect(contactDetailsImage).toBeTruthy()
    })

})
