/**
 * This script allow us to use multiple conditional criteria for showing/hiding fields on the QA Enquiry form.
 * * The form name and field ids are hardcoded and currently match the form name and field names that are set within the CMS.
 * * The form name and field names MUST NOT be changed within the CMS, any change will prevent this script from working!
 */

export default function formMultiConditionals() {
    // Get form name.
    const formName = document.querySelector('input[type="hidden"][name="formType"]');
    let propertyDetailsUnits;
    let propertyDetailsBedrooms;
    let additionalProperty1;
    let additionalProperty2;

    function clearAdditionalPropertyField(group) {
        group.style.display = 'none';
        group.querySelectorAll('div[data-eforms-validate-type="group"]').forEach((el, index) => {
            if (index >= 2) {
                el.style.display = 'none';
                el.querySelector('.eforms-field').classList.remove('eforms-field--valid', 'eforms-field--error');
            }
        });
        // group.querySelector('label [for="selectpostcode"]').style.display = 'none'
        group.querySelector('.eforms-error-list').innerHTML = '';
    }

    // Hide the field and reset error messages.
    function hideAndReset(input) {
        input.value = '';
        input.parentNode.parentNode.parentNode.style.display = 'none';
        if (document.querySelector(`li.${input.id}`)) {
            input.parentNode.parentNode.classList.remove('eforms-field--valid', 'eforms-field--error');
            document.querySelector(`li.${input.id}`).remove();
        }
    }

    // Hide fields until a business type has been selected.
    function hideFields() {
        // Hide, clear the value and any error messages for the Number of Units and Number of Bedrooms fields.
        hideAndReset(propertyDetailsUnits);
        hideAndReset(propertyDetailsBedrooms);

        // Clear the fields used in the additional property field groups.
        clearAdditionalPropertyField(additionalProperty1);
        clearAdditionalPropertyField(additionalProperty2);
    }

    // Clears values from the additional property fields.
    function clearAdditionalPropertyFields() {
        const fields = document.querySelectorAll(`
            fieldset[name="additional_property1"] input,
            fieldset[name="additional_property1"] select,
            fieldset[name="additional_property2"] input,
            fieldset[name="additional_property2"] select
        `);
        // Uncheck if radio button or checkbox else clear the value.
        fields.forEach((field) => {
            if (field.type === 'radio' || field.type === 'checkbox') {
                field.checked = false;
            } else {
                field.value = '';
            }
        });
    }

    // Check value of dropdown and show/hide fields.
    function checkFieldValue() {
        const { value } = this;

        // Initially hide all defined fields.
        hideFields();

        // Clear any values from the additional property fields.
        clearAdditionalPropertyFields();

        // Show fields/additional property group based on the selected business type.
        if (value === '6' || value === '7') {
            propertyDetailsUnits.parentNode.parentNode.parentNode.style.display = 'block';
            additionalProperty1.style.display = 'block';
        } else if (value === '1' || value === '5') {
            propertyDetailsBedrooms.parentNode.parentNode.parentNode.style.display = 'block';
        }
    }

    // Check if the form is the QA enquiry form and set the field variables.
    if (formName && formName.value === 'VisitScotland Quality Assurance Scheme - Enquiry Form') {
        // Check if dropdown fields exist and add event listener.
        const businessTypeField = document.querySelector('#property_details__businessType');
        propertyDetailsUnits = document.querySelector('#property_details__units');
        propertyDetailsBedrooms = document.querySelector('#property_details__bedrooms');
        additionalProperty1 = document.querySelector('fieldset[name="additional_property1"]');
        additionalProperty2 = document.querySelector('fieldset[name="additional_property2"]');

        // Hide all the multi-conditional fields.
        hideFields();

        // Listen for business type changing and show/hide fields based on the selected value.
        if (businessTypeField) {
            businessTypeField.addEventListener('change', checkFieldValue);
        }
    }
}
