
describe('News List', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()
        await page.goto(global.__BASEURL__ + '/site/news/')
    })

    afterAll(async () => {
        await page.close()
    })

    afterAll(async () => {
        await page.close()
    })

    test('News list is visible', async () => {
        const el = await page.waitForSelector('[data-test="component-list"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('News list contains cards', async () => {
        const el = await page.waitForSelector('[data-test="component-list"] [data-test="component-card"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('News list has filter: regions', async () => {
        const el = await page.waitForSelector('[data-test="vs-list"] [data-test="vs-list-filter-regions"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('News list has filter: categories', async () => {
        const el = await page.waitForSelector('[data-test="vs-list"] [data-test="vs-list-filter-categories"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('News list has paging', async () => {
        const el = await page.waitForSelector('[data-test="vs-list"] .vs-list-pagination', { visible: true })
        expect(el).toBeTruthy()
    })


})
