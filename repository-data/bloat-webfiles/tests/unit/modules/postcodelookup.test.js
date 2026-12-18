import { mount } from '@vue/test-utils'

import { lookupPostcode } from '@ideal-postcodes/core-browser'
import vsLookup from '@/vs-form/components/VsLookup.vue'

jest.mock('@ideal-postcodes/core-browser', () => ({
    Client: jest.fn(),
    lookupPostcode: jest.fn().mockResolvedValue([]),
}))

describe('Postcode Lookup', () => {
    let wrapper

    beforeEach(() => {
        jest.clearAllMocks()
        wrapper = mount(vsLookup)
    })

    afterEach(() => {
        wrapper.destroy()
    })

    it('renders the input field', () => {
        expect(wrapper.find('input').exists()).toBe(true)
    })
    it('should make a call to the postcode api', async () => {
        const inputbox = wrapper.find('input')
        await inputbox.setValue('G82 3BD')
        expect(wrapper.vm.postcode).toBe('G82 3BD')
        expect(lookupPostcode).toHaveBeenCalledWith({
            client: wrapper.vm.client,
            postcode: 'G82 3BD',
        })
    })
})
