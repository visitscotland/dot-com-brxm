
describe('Card', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()
        await page.goto(global.__BASEURL__ + '/site/news/')
    })

    afterAll(async () => {
        await page.close()
    })

    test('Does not contain freemarker resource bundle error message(s)', async () => {
        const pageContent = await page.content()
        expect(pageContent).not.toMatch(/\?\?\?/)
    })

    test('Card is visible', async () => {
        const card = await page.waitForSelector('[data-test="component-card"]', { visible: true })
        expect(card).toBeTruthy()
    })

    test('Card has a link, <a> element with an href attribute', async () => {
        const cardLink = await page.waitForSelector('[data-test="component-card"] a[href]', { visible: true })
        expect(cardLink).toBeTruthy()
    })

    test('Card has a title', async () => {
        const title = await page.waitForSelector('[data-test="component-card"] [data-test="component-card-title"]', { visible: true })
        expect(title).toBeTruthy()
    })

    test('Card has a date', async () => {
        const date = await page.waitForSelector('[data-test="component-card"] [data-test="component-card-date"]', { visible: true })
        expect(date).toBeTruthy()
    })

    test('Card has an image', async () => {
        const image = await page.waitForSelector('[data-test="component-card"] [data-test="component-card-image"]', { visible: true })
        expect(image).toBeTruthy()
    })

    test('Card has a summary', async () => {
        const summary = await page.waitForSelector('[data-test="component-card"] [data-test="component-card-summary"]', { visible: true })
        expect(summary).toBeTruthy()
    })

})
