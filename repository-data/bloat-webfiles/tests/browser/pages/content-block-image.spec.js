
describe('Content Blocks: Image', () => {

    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()
        await page.goto(global.__BASEURL__ + '/site/test/standardarticle/_dev-testing/test-content-block---image')
    })

    afterAll(async () => {
        await page.close()
    })

    test('Image content block is visible', async () => {
        const image = await page.waitForSelector('[data-test="content-block-image"]', { visible: true })
        expect(image).toBeTruthy()
    })

    test('Image content block has an <img> element', async () => {
        const imageElement = await page.waitForSelector('[data-test="content-block-image"] img', { visible: true })
        expect(imageElement).toBeTruthy()
    })

    test('Image content block has a description', async () => {
        const imageDescription = await page.waitForSelector('[data-test="content-block-image"] [data-test="content-block-description"]', { visible: true })
        expect(imageDescription).toBeTruthy()
    })

    test('Image content block has a credit', async () => {
        const imageCredit = await page.waitForSelector('[data-test="content-block-image"] [data-test="content-block-credit"]', { visible: true })
        expect(imageCredit).toBeTruthy()
    })

    // test('Image content block displays SM image between 0 and 360px', async () => {
    //     await page.setViewport({
    //         width: 300,
    //         height: 600
    //     })

    //     await page.evaluate(() => {
    //         window.scroll({
    //             top: document.body.scrollHeight - window.innerHeight,
    //             left: 0,
    //             behavior: 'smooth'
    //         })
    //     })

    //     await page.waitFor(3000)

    //     const src = await page.$eval('[data-test="content-block-image"] .lazyloaded', img => img.currentSrc)

    //     expect(src).toMatch(/sm$/)
    // })

    // test('Image content block displays MD image between 360px and 720px ', async () => {
    //     await page.setViewport({
    //         width: 540,
    //         height: 720
    //     })

    //     await page.waitFor(3000)

    //     const src = await page.$eval('[data-test="content-block-image"] .lazyloaded', img => img.currentSrc)

    //     expect(src).toMatch(/md$/)
    // })

    // test('Image content block displays LG image between 720px and 1280px ', async () => {
    //     await page.setViewport({
    //         width: 900,
    //         height: 720
    //     })

    //     await page.waitFor(3000)

    //     const src = await page.$eval('[data-test="content-block-image"] .lazyloaded', img => img.currentSrc)

    //     expect(src).toMatch(/lg$/)
    // })

    // test('Image content block displays XL image between 1280px and 1920px ', async () => {
    //     await page.setViewport({
    //         width: 1460,
    //         height: 900
    //     })

    //     await page.waitFor(3000)

    //     const src = await page.$eval('[data-test="content-block-image"] .lazyloaded', img => img.currentSrc)

    //     expect(src).toMatch(/xl$/)
    // })

})
