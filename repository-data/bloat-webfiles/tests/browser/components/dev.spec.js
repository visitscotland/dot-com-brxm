
describe('Dev', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()
        await page.goto(global.__BASEURL__ + '/site/test-components/')
    })

    afterAll(async () => {
        await page.close()
    })

    test('Dev component is visible', async () => {
        const el = await page.waitForSelector('[data-test="component-dev"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('Dev component\'s heading is visible', async () => {
        const el = await page.waitForSelector('[data-test="component-dev-heading"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('Dev component\'s description is visible', async () => {
        const el = await page.waitForSelector('[data-test="component-dev-description"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('Dev component\'s HTML is visible', async () => {
        const el = await page.waitForSelector('[data-test="component-dev-html"]', { visible: true })
        expect(el).toBeTruthy()
    })

})
