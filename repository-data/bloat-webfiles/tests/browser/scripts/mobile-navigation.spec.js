const devices = require('puppeteer/DeviceDescriptors')

let page
let browser = global.__BROWSER__

describe('Mobile Menu', () => {

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site')
    })

    afterAll(async () => {
        await page.close()
    })

    test('View the menu button on a mobile', async () => {
        await page.emulate(devices['iPhone 6'])
        const menuButton = await page.waitForSelector('[data-btn-menu]', {
            visible: true
        })

        expect(menuButton).toBeTruthy()
    })

    test('The Mobile Menu is hidden on mobile', async () => {
        await page.emulate(devices['iPhone 6'])
        const mobileMenuVisiblity = await page.evaluate(() => {
            const mobileMenu = document.querySelector('[data-test-mobile-nav]')

            return window.getComputedStyle(mobileMenu).getPropertyValue('display')
        })

        expect(mobileMenuVisiblity).toBe('none')
    })

    test('Scenario ORG-170-F7S1 – View the main menu on a mobile', async () => {
        await page.emulate(devices['iPhone 6'])

        await page.click('button.button-menu')
        await page.waitForSelector('[data-test-mobile-nav]')
        const mainMenu = await page.$('[data-test-mobile-nav]')
        expect(mainMenu).toBeTruthy()
    })

    test('The Mobile Menu is hidden on mobile when Menu is open and Menu/Close button is clicked', async () => {
        await page.emulate(devices['iPhone 6'])

        await page.click('button.button-menu')
        const mobileMenuVisiblity = await page.evaluate(() => {
            const mobileMenu = document.querySelector('[data-test-mobile-nav]')

            return window.getComputedStyle(mobileMenu).getPropertyValue('display')
        })

        expect(mobileMenuVisiblity).toBe('none')
    })
})
