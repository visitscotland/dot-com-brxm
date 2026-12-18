
describe('Events List', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()
        await page.goto(global.__BASEURL__ + '/site/events/')
    })

    afterAll(async () => {
        await page.close()
    })

    test('Events list is visible', async () => {
        const el = await page.waitForSelector('[data-test="component-events-list"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('Events list contains cards', async () => {
        const el = await page.waitForSelector('[data-test="component-events-list"] [data-test="component-card-event"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('Events list has filter: regions', async () => {
        const el = await page.waitForSelector('[data-test="component-events-list"] [data-test="vs-list-filter-regions"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('Events list has filter: eventtopics', async () => {
        const el = await page.waitForSelector('[data-test="component-events-list"] [data-test="vs-list-filter-eventtopics"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('Events list has paging', async () => {
        const el = await page.waitForSelector('[data-test="component-events-list"] .vs-list-pagination', { visible: true })
        expect(el).toBeTruthy()
    })

})
