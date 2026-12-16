// Test the back to top functionallity
describe('Back to Top', () => {
    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()

        await page.goto(global.__BASEURL__ + '/site/test-components')
    })

    afterAll(async () => {
        await page.close()
    })

    test('The back to top button appears on scroll ', async () => {
        await page.setViewport({ width: 1200, height: 800 })
        await page.waitFor(500)
        await page.evaluate(() => window.scrollBy(0, 1000))
        await page.waitFor(600)
        const backToTopVisible = await page.evaluate(() => {
            const backToTop = document.querySelector('[data-back-to-top]')
            return window.getComputedStyle(backToTop).getPropertyValue('visibility')
        })
        expect(backToTopVisible).toBe('visible')
    })

    // test('The back to top button scrolls to the top of the page when clicked', async () => {
    //     await page.waitForSelector('[data-back-to-top]')
    //     page.click('[data-back-to-top]')

    //     await page.waitFor(600)

    //     const scrollPosition = await page.evaluate(() => window.pageYOffset)

    //     expect(scrollPosition).toBe(0)
    // })

})
