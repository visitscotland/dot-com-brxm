
// Video tests to run.
var videoTests = [
    {
        name: 'Youtube #1',
        url: global.__BASEURL__ + '/site/test/standardarticle/_dev-testing/test-content-block---video-youtube-1'
    },
    {
        name: 'Youtube #2',
        url: global.__BASEURL__ + '/site/test/standardarticle/_dev-testing/test-content-block---video-youtube-2'
    }
    // {
    //     name: 'Vimeo',
    //     url: global.__BASEURL__ +
    // '/site/test/standardarticle/_dev-testing/test-content-block---video-vimeo'
    // }
];

// Loop through video tests.
videoTests.forEach(function(videoTest) {

    let testURL = videoTest.url

    describe('Content Blocks: Video - ' + videoTest.name, () => {

        let page
        let browser = global.__BROWSER__

        beforeAll(async () => {
            page = await browser.newPage()

            await page.goto(testURL)
        })

        afterAll(async () => {
            await page.close()
        })

        test('Scenario ORG-183-F3S1 – View a video', async () => {
            const video = await page.waitForSelector('[data-test="content-block-video"]', { visible: true })

            expect(video).toBeTruthy()

            const videoHeading = await page.waitForSelector('[data-test="content-block-video"] [data-test="content-block-video-heading"]', { visible: true })

            expect(videoHeading).toBeTruthy()
        })

        // test('Scenario ORG-183-F3S2 – Play a video', async () => {

        //     // scroll page to trigger lazy loading.
        //     await page.evaluate(() => window.scrollBy(0, window.innerHeight))

        //     await page.waitFor(500)

        //     const video = page.waitForSelector('[data-test="content-block-video"] .plyr--ready', { visible: true })

        //     expect(video).toBeTruthy()

        //     await page.click('[data-test="content-block-video"] .plyr')

        //     expect(
        //         await page.waitForSelector('[data-test="content-block-video"] .plyr--playing')
        //     ).toBeTruthy()

        // })

        // test('Scenario ORG-183-F3S5 – Play a video on a mobile', async () => {
        //     await page.setViewport({
        //         width: 300,
        //         height: 600
        //     })

        //     await page.waitForSelector('[data-test="content-block-video"] .plyr--ready')

        //     await page.click('[data-test="content-block-video"] .plyr--ready')

        //     expect(
        //         await page.waitForSelector('[data-test="content-block-video"] .plyr--playing')
        //     ).toBeTruthy()
        // }, 30000)

        // test('Scenario ORG-183-F3S3 – Full screen a video & Scenario ORG-183-F3S4 – Reduce a video', async () => {
        //     const browser = await puppeteer.launch({headless: false, slowMo: 100})

        //     const page = await browser.newPage()

        //     await page.goto(testURL)

        //     await page.waitForSelector('[data-test="content-block-video"] .plyr--ready')

        //     await page.click('[data-test="content-block-video"] .plyr--ready')

        //     await page.waitForSelector('[data-test="content-block-video"] .plyr--playing')

        //     await page.waitForSelector('[data-test="content-block-video"] button[data-plyr="fullscreen"]')

        //     await page.click('[data-test="content-block-video"] button[data-plyr="fullscreen"]')

        //     await page.waitFor(500)

        //     const isFullscreen = await page.evaluate(() => document.webkitIsFullScreen)

        //     expect(isFullscreen).toBeTruthy()

        //     await page.click('[data-test="content-block-video"] button[data-plyr="fullscreen"]')

        //     await page.waitFor(500)

        //     const isNotFullscreen = await page.evaluate(() => document.webkitIsFullScreen)

        //     expect(isNotFullscreen).toBeFalsy()

        //     browser.close()

        // }, 30000)

        // test('Scenario ORG-183-F3S6 – Full screen a video on a mobile & Scenario ORG-183-F3S7 – Reduce a video on a mobile', async () => {
        //     const browser = await puppeteer.launch({headless: false, slowMo: 100})

        //     const page = await browser.newPage()

        //     await page.goto(testURL)

        //     await page.setViewport({
        //         width: 300,
        //         height: 600
        //     })

        //     await page.waitFor(500)

        //     await page.waitForSelector('[data-test="content-block-video"] .plyr--ready')

        //     await page.click('[data-test="content-block-video"] .plyr--ready')

        //     await page.waitForSelector('[data-test="content-block-video"] .plyr--playing')

        //     await page.waitForSelector('[data-test="content-block-video"] button[data-plyr="fullscreen"]')

        //     await page.click('[data-test="content-block-video"] button[data-plyr="fullscreen"]')

        //     await page.waitFor(500)

        //     const isFullscreen = await page.evaluate(() => document.webkitIsFullScreen)

        //     expect(isFullscreen).toBeTruthy()

        //     await page.click('[data-test="content-block-video"] button[data-plyr="fullscreen"]')

        //     await page.waitFor(500)

        //     const isNotFullscreen = await page.evaluate(() => document.webkitIsFullScreen)

        //     expect(isNotFullscreen).toBeFalsy()

        //     await page.waitFor(500)

        //     browser.close()

        // }, 30000)


    })

})
