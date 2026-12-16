let page
let browser = global.__BROWSER__

describe('Main Menu', () => {

    beforeAll(async () => {
        page = await browser.newPage()
        await page.setViewport({
            width: 1280,
            height: 800
        })
        await page.goto(global.__BASEURL__ + '/site')
    })

    afterAll(async () => {
        await page.close()
    })

    test('Scenario ORG-170-F6S1 – View the single tier sub menu', async () => {

        const mainMenuDisplay = await page.evaluate(() => {
            const thirdNav = document.querySelector('[data-test-main-nav]')
            return window.getComputedStyle(thirdNav).getPropertyValue('display')
        })
        expect(mainMenuDisplay).toBe('block')

    })
    test('Scenario ORG-170-F6S2 – Check Menu items on single tier menu', async () => {
        await page.waitForSelector('.main-nav__link')
        await page.hover('.main-nav__link')
        await page.waitForSelector('[data-main-navigation-toggle]')
        const secondNavVisibility = await page.evaluate(() => {
            const secondNav = document.querySelector('[data-main-navigation-toggle]')
            return window.getComputedStyle(secondNav).getPropertyValue('visibility')
        })
        expect(secondNavVisibility).toBe('visible')
    })

})
