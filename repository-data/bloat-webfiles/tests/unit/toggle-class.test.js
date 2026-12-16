import toggleClass from '../../assets/src/scripts/global/helpers/toggle-class'

// Test toggle class function
describe('toggleClass', () => {
    test('Add class if it doesnt exist', () => {
        document.body.innerHTML = '<div class="second-nav"></div>'
        const element = document.querySelector('.second-nav')
        toggleClass(element, 'second-nav--show')
        expect(element.classList).toContain('second-nav--show')
    })

    test('Remove Class if it already exists', () => {
        document.body.innerHTML = '<div class="second-nav"></div>'
        const element = document.querySelector('.second-nav')
        toggleClass(element, 'second-nav')
        expect(element.classList).not.toContain('second-nav')
    })

})
