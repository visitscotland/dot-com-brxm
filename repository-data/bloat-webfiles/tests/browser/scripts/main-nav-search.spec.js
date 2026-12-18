describe('Main Nav Search', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site/')
    })

    afterAll(async () => {
        await page.close()
    })

    /**
     * Desktop
     */

    test('Desktop: Button to show form is visible', async () => {
        await page.setViewport({ width: 1200, height: 800 })
        const el = await page.waitForSelector('[data-test="main-nav-search-show-button"]', { visible: true })
        expect(el).toBeTruthy()
    })

    test('Desktop: Search form is not visible by default', async () => {
        await page.setViewport({ width: 1200, height: 800 })
        const el = await page.waitForSelector('[data-test="main-nav-search-form"]', { hidden: true })
        expect(el).toBeTruthy()
    })

    test('Desktop: Search form is visible when menu is open', async () => {
        await page.setViewport({ width: 1200, height: 800 })
        await page.waitForSelector('[data-test="main-nav-search-show-button"]', { visible: true })
        await page.click('[data-test="main-nav-search-show-button"]')
        await page.waitFor(1000)
        const el = await page.waitForSelector('[data-test="main-nav-search-form"]', { visible: true })
        expect(el).toBeTruthy()
    })

    /**
     * Mobile
     */

    test('Mobile: Button to show form is hidden for mobile devices', async () => {
        await page.setViewport({ width: 400, height: 600 })
        const el = await page.waitForSelector('[data-test="main-nav-search-show-button"]', { hidden: true })
        expect(el).toBeTruthy()
    })

    test('Mobile: Search form is not visible by default', async () => {
        await page.setViewport({ width: 1200, height: 800 })
        const el = await page.waitForSelector('[data-test="mobile-nav-search-form"]', { hidden: true })
        expect(el).toBeTruthy()
    })

    test('Mobile: Search form is visible when menu is open', async () => {
        await page.setViewport({ width: 400, height: 600 })
        await page.waitForSelector('[data-test="mobile-nav-menu-button"]', { visible: true })
        await page.click('[data-test="mobile-nav-menu-button"]')
        await page.waitFor(1000)
        const el = await page.waitForSelector('[data-test="mobile-nav-search-form"]', { visible: true })
        expect(el).toBeTruthy()
    })

})
