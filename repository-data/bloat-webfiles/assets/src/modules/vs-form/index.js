import './js/hippo-cms-forms.jquery';

import Vue from 'vue';
import VsForm from './App.vue';
import VsDatepicker from './components/VsDatepicker.vue';
import VsLookup from './components/VsLookup.vue';

/**
 *  Create the Vue instance with a dynamically defined data model.
 */

const dataObject = {};

// Dynamic object to define Vue instance's data.
function getDynamicFieldData() {
    document.querySelectorAll('[v-model]').forEach((field) => {
        dataObject[field.getAttribute('v-model')] = field.value;
    });
}

getDynamicFieldData();

// Create Vue instance.
// eslint-disable-next-line no-new
new Vue({
    el: 'vs-form',
    components: {
        VsForm,
        VsLookup,
        VsDatepicker,
    },
    filters: {
        // Tokenized data in CMS =
        // Filter for defining default text shown on form tokens, when nothing has been entered.
        replaceText(value, defaultText) {
            if (!value) return defaultText;
            return value;
        },
    },
    data() {
        return dataObject;
    },
    methods: {
        setAddress(data, identifier, value, id) {
            // Create arrays for address data (in order) and field identifiers.
            const addressData = [data.line1, data.line2, data.line3, data.town, data.county];
            const fieldIdentifiers = ['address_line1', 'address_line2', 'address_line3', 'city', 'county'];

            // Get the group prefix so that the address info is only added to current address group.
            const groupPrefix = id.split('__')[0];

            // Update remaining address group fields.
            fieldIdentifiers.forEach((fieldId, index) => {
                document.querySelector(`[name="${groupPrefix}"] [id*="${fieldId}"]`).value = addressData[index];
                document.querySelector(`[name="${groupPrefix}"] [id*="${fieldId}"]`).focus();
                document.querySelector(`[name="${groupPrefix}"] [id*="${fieldId}"]`).blur();
            });

            this.removeUpdatingClass(identifier, value);
        },
        triggerChange(ele) {
            const el = document.querySelector(`#${ele}`);
            const event = new Event('change');
            el.dispatchEvent(event);
        },
        removeUpdatingClass(identifier, value) {
            this.$nextTick(() => {
                // DOM is now updated
                const el = document.querySelector(`${identifier}${value}`);
                el.classList.remove('updating');
            });
        },
    },
});
