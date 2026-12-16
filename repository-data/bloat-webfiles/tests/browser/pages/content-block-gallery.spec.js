// Test content gallery
describe('Content Blocks: Article', () => {
    let page
    let browser = global.__BROWSER__

    beforeAll(async () => {
        page = await browser.newPage()
        await page.goto(global.__BASEURL__ + '/site')
    })

    afterAll(async () => {
        await page.close()
    })

    test('Scenario ORG-25-F1S1 – View Gallery Page ', async () => {
        const gallery = await page.waitForSelector('[data-test="content-block-gallery"]', { visible: true })
        expect(gallery).toBeTruthy()
    })

    test('Scenario ORG-25-F1S2 – View Gallery Page on a Mobile', async () => {
        await page.setViewport({ width: 400, height: 600 })
        const gallery = await page.waitForSelector('[data-test="content-block-gallery"]', { visible: true })
        expect(gallery).toBeTruthy()
    })

    test('Scenario ORG-25-F1S3 – View Gallery Items on a Desktop or Laptop', async () => {
        const galleryItems = await page.evaluate(() => {
            const items = Array.from(document.querySelectorAll('a.vs-gallery__item'))
            return items
          })
          expect(galleryItems.length).toBe(5)
    })


    // test('Scenario ORG-25-F1S4 – View Gallery Items on a Desktop or Laptop', async () => {
    //     const videoIconVisibility = await page.evaluate(() => {
    //         const item = document.querySelector('div.vs-gallery__item--video')
    //         const videoIcon = item.querySelector('span.vs-gallery__item--video__icon')
    //         return videoIcon.getPropertyValue('display')
    //       })
    //       console.log(videoIconVisibility)
    //       //expect(galleryItems.length).toBe(5)
    // })

    test('Scenario ORG-25-F1S5 – View Gallery Items on a mobile', async () => {
        await page.setViewport({ width: 400, height: 600 })
        const galleryItems = await page.evaluate(() => {
            const items = Array.from(document.querySelectorAll('a.vs-gallery__item'))
            return items
          })
          expect(galleryItems.length).toBe(5)
    })

    // test('Scenario ORG-25-F2S3 – Open Gallery Item to check numbering on a desktop', async () => {
    //       await page.click('div.vs-gallery__item--item-2')
    //       const counter = await page.evaluate(() => document.querySelector('div.pswp__counter').textContent.trim())
    //       await page.click('button.pswp__button--close')
    //       await page.waitFor(500)
    //       expect(counter).toBe('2 / 5')
    // })

    // test('Scenario ORG-25-F3S3 – Close Image Gallery Item on a desktop', async () => {
    //       await page.click('div.vs-gallery__item--item-2')
    //       await page.click('button.pswp__button--close')
    //       await page.waitFor(500)
    //       await page.waitForSelector('div.pswp')
    //       const galleryDisplay = await page.evaluate(() => {
    //         const gallery = document.querySelector('.pswp')
    //         return window.getComputedStyle(gallery).getPropertyValue('display')
    //     })
    //     expect(galleryDisplay).toBe('none')

    // })
})
