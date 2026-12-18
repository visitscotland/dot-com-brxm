
// Test the news document template.
describe('Event Details', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site/test/events/future-event-1')
    })

    test('Page does not contain freemarker resource bundle error message(s)', async () => {
        const pageContent = await page.content()

        expect(pageContent).not.toMatch(/\?\?\?/)
    })

    test('Event has title', async () => {
        const title = await page.waitForSelector('[data-test="page-event-title"]')

        expect(title).toBeTruthy()
    })

    test('Share links are visible', async () => {

        const share = await page.waitForSelector('[data-test="share"]')

        expect(share).toBeTruthy()
    })

})
