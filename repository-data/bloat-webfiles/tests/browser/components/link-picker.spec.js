describe('Masonry Link Picker component', () => {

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

    test('Masonry Link Picker is visible', async () => {
        const masonryLinks = await page.$('[data-test="masonry-links"]')
        expect(masonryLinks).toBeTruthy()
    })

    test('Masonry Link Picker title is visible', async () => {
        const masonryLinksHeading = await page.$('[data-test="masonry-links-heading"]')
        expect(masonryLinksHeading).toBeTruthy()
    })
})
