// Test the basics of step by step
describe('Step by step', () => {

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

    test('Step by step guide is visible', async () => {
        const stepByStep = await page.$('[data-test="step-by-step"]')
        expect(stepByStep).toBeTruthy()
    })

    test('Step by step guide title is visible', async () => {
        const stepByStepHeading = await page.$('[data-test="step-by-step__heading"]')
        expect(stepByStepHeading).toBeTruthy()
    })

    test('Step by step download is visible', async () => {
        const stepByStepHeading = await page.$('[data-test="step-by-step"] [data-test="download"]')
        expect(stepByStepHeading).toBeTruthy()
    })

})
