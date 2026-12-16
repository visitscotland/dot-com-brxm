// Test the basics of masonry links
describe('Introduction', () => {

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

    test('Introduction is visible', async () => {
        const el = await page.$('[data-test="introduction"]')
        expect(el).toBeTruthy()
    })

    test('Introduction title is visible', async () => {
        const el = await page.$('[data-test="introduction-title"]')
        expect(el).toBeTruthy()
    })

    test('Introduction subtitle is visible', async () => {
        const el = await page.$('[data-test="introduction-subtitle"]')
        expect(el).toBeTruthy()
    })

    test('Introduction content is visible', async () => {
        const el = await page.$('[data-test="introduction-content"]')
        expect(el).toBeTruthy()
    })

    test('Introduction image 1 is visible', async () => {
        const el = await page.$('[data-test="introduction-image1"]')
        expect(el).toBeTruthy()
    })

    test('Introduction image 2 is visible', async () => {
        const el = await page.$('[data-test="introduction-image2"]')
        expect(el).toBeTruthy()
    })

    test('Introduction link is visible', async () => {
        const el = await page.$('[data-test="introduction-link"]')
        expect(el).toBeTruthy()
    })

    test('Introduction body is visible', async () => {
        const el = await page.$('[data-test="introduction-body"]')
        expect(el).toBeTruthy()
    })

})
