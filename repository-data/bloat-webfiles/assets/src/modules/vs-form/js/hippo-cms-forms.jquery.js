import convertToUnix from '../../../scripts/global/helpers/convertToUnix';

/* eslint-disable */
(function($) {
    let isBregForm;

    $.fn.hippoCmsForm = function(options) {
        let isPrintable =
            $('#submitButton')
                .text()
                .indexOf('Print') >= 0
                ? true
                : false;

        // settings object.
        var settings = $.extend(
            {
                formContainerQuerySelector: null,
                ajaxValidationUrl: null,
                conditions: null,
                language: 'en',
                printable: isPrintable
            },
            options
        );

        // create object for the form.
        let $form = $(this);

        isBregForm = $form.attr('data-isBregForm');

        initDatePicker(settings);
        initFormBranchingAndValidation($form, settings);
        initReviewPage();
        initCharacterCounter();

        // Run if form is printable
        if (settings.printable) {
            disablePrintFields();
            updatePrintButton();
        }
    };

    /**
     * REVIEW FEATURE
     * Get input values and updates related review field
     * -------------------------------------------------------------------------------------------------
     */
    // Update review page labels on load
    function initReviewPage() {
        if ($('.review-feature').data('reviewFeature')) {
            $('.eforms-field *:input').map(function() {
                updateReviewValues($(this), true);
            });

            let likertTables = $('table[data-likert-id]');
            if (likertTables.length) {
                addLikertLabelsToReview(likertTables);
            }
        }
    }

    // Add likert question labels to the review on load
    function addLikertLabelsToReview(likertTables) {
        likertTables.map(function() {
            let reviewElement = getMatchingReviewElement(
                $(this).data('likert-id')
            );

            $(this)
                .find('td.eforms-likert-question')
                .map(function() {
                    reviewElement
                        .find('.review-value')
                        .append(
                            '<div class="likert-statement" data-question="' +
                                $(this).text() +
                                '"><p class="likert-q">' +
                                $(this).text() +
                                '</p><p class="likert-a"><span class="no-answer">N/A</span></p></div>'
                        );
                });
        });
    }

    // Update review elements values
    function updateReviewValues(field, isLabel) {
        let reviewElement = getReviewElement(field);
        let selector = isLabel ? '.review-label' : '.review-value';
        let value = isLabel ? getLabelValues(field) : getInputValues(field);

        if (typeof value === 'object' && !isLabel) {
            if (getFieldType(field) === 'likert') {
                updateLikertList(reviewElement, selector, value);
            } else if (
                getFieldType(field) === 'checkboxGroup' ||
                getFieldType(field) === 'otherInput'
            ) {
                updateCheckboxList(reviewElement, selector, value);
            } else if (getFieldType(field) === 'datetime') {
                updateDatetimeList(reviewElement, selector, value);
            }
        } else {
            // check for empty value
            if (!isLabel && value == '') {
                reviewElement
                    ? reviewElement
                          .find(selector)
                          .html("<span class='no-answer'>N/A</span>")
                    : '';
            } else {
                // Replace carriage returns with <br> tags for the review tab.
                value = getFieldType(field) === 'textarea' ? value.replace(/(\r\n|\n|\r)/g, '<br>') : value;

                reviewElement ? reviewElement.find(selector).html(value) : '';
            }
        }
    }

    // Get review element matching field to update
    function getReviewElement(field) {
        let isOtherField = getFieldType(field) === 'otherInput' ? true : false;
        let fieldId = getFieldId(field, isOtherField);
        return getMatchingReviewElement(fieldId);
    }

    function getMatchingReviewElement(fieldId) {
        return $('[data-review-field-id="' + fieldId + '"]');
    }

    // Get values for each field to update review page
    function getLabelValues(field) {
        return field
            .closest('.eforms-field')
            .find('.label.ref')
            .text();
    }

    function getInputValues(field) {
        if (getFieldType(field) === 'datetime') {
            return getDatetimeValues(field);
        }
        if (getFieldType(field) === 'likert') {
            return getLikertValues(field);
        }
        if (getFieldType(field) === 'checkboxGroup') {
            return getGroupValues(field);
        }
        if (getFieldType(field) === 'otherInput') {
            return getGroupValues(field, true);
        }
        if (getFieldType(field) === 'dropdown') {
            return field.find('option:selected').text();
        }
        if (getFieldType(field) === 'fileUpload') {
            return field.val().replace(/C:\\fakepath\\/i, '');
        }

        return field.val();
    }

    function getFieldType(field) {
        if (field[0] && field[0].name) {
            if (
                field[0].name.toLowerCase().includes("datetime") &&
                !field[0].name.toLowerCase().includes("singleday-check") &&
                (field[0].type !== "hidden" ||
                (field[0].type === "hidden" &&
                    field[0].parentNode.classList.contains(
                    "vs-datepicker__hidden-input"
                )))
            ) {
                return "datetime";
            }
        }
        if (field.data("likert")) {
            return "likert";
        } else if (field.attr("name") && field.attr("name").endsWith("-other")) {
            return "otherInput";
        } else if (field.is("select")) {
            return "dropdown";
        } else if (field.is("input[type=file]")) {
            return "fileUpload";
        } else if (field.is(":checkbox") || field.is(":radio")) {
            return "checkboxGroup";
        } else if (field.is("textarea")) {
            return "textarea";
        } else {
            return "input";
        }
    }


    function getFieldId(field, isOtherField) {
        if (isOtherField) {
            return field.data('field-id');
        }
        if (getFieldType(field) === 'checkboxGroup') {
            return field.attr('name');
        }
        if (getFieldType(field) === 'likert') {
            return field.data('likert-id');
        }
        return field.attr('id');
    }

    // get input values for Checkbox groups
    function getGroupValues(field, isOtherField) {
        return $(
            ".eforms-field *:input[name='" +
                getFieldId(field, isOtherField) +
                "']"
        )
            .filter(':checked')
            .map(function() {
                if ($(this).siblings().length == 1) {
                    if (
                        !$(this)
                            .attr('id')
                            .endsWith('-other')
                    ) {
                        return $(this)
                            .siblings()
                            .text();
                    } else {
                        return isOtherField
                            ? field.val()
                            : getOtherCheckboxVal($(this));
                    }
                }
            })
            .get();
    }
    function getDatetimeValues(field) {
        let json = `${field[0].value}`;
        let obj = json ? JSON.parse(json) : '';

        return obj;
    }
    function getOtherCheckboxVal(otherCheckbox) {
        let otherInputId = otherCheckbox.data('other-value-id');
        return $("[data-other-value-id='" + otherInputId + "-input']").val();
    }

    // get input values Likerts
    function getLikertValues(field) {
        // Update current table
        let likertTable = $(
            ".review-field[data-review-field-id='" + getFieldId(field) + "']"
        );

        likertTable.find('.likert-q').each(function() {
            //remove duplicate answer
            if ($(this).text() === field.attr('name')) {
                $(this)
                    .siblings('.likert-a')
                    .remove();
            }
        });

        // Returning new object with question & answer
        return {
            name: field.attr('name'),
            value: field.val()
        };
    }

    function updateDatetimeList(reviewElement, selector, value) {
        if (reviewElement) {
            const list = reviewElement.find(selector);
            let html = '';

            if (!$.isEmptyObject(value)) {
                html = `
                    <div class="col-4 col-md-2">${value.start}<br>${value.startTime}</div>
                    <div class="col-2 col-md-1">to</div>
                    <div class="col-4 col-md-2">${value.end}<br>${value.endTime}</div>
                `;
            } else {
                html =
                    '<div class="col-12"><span class="no-answer">N/A</span></div>';
            }

            list.html(html);
        }
    }

    // Update review page UI for checkboxes
    function updateCheckboxList(reviewElement, selector, value) {
        if (reviewElement) {
            let list = reviewElement.find(selector).empty();

            if (value.length > 0) {
                list.append(
                    '<div class="col-12 col-sm-6 col-md-3 mb-3"><div class="group-item"><span>' +
                        value.join(
                            '</span></div></div><div class="col-12 col-sm-6 col-md-3 mb-3"><div class="group-item"><span>'
                        ) +
                        '</span></div></div>'
                );
            } else {
                list.html(
                    "<div class='col-12 col-sm-6 col-md-3 mb-3'><span class='no-answer'>N/A</span></div>"
                );
            }
        }
    }

    // Update review page UI for Likerts
    function updateLikertList(reviewElement, selector, value) {
        if (reviewElement) {
            reviewElement
                .find(selector)
                .find(".likert-statement[data-question='" + value.name + "']")
                .append('<p class="likert-a">' + value.value + '</p>');
        }
    }

    // Handle conditional fields
    function toggleConditionalReviewEl(conditionalField) {
        let reviewElement = getReviewElement(conditionalField);
        conditionalField.is(':hidden')
            ? reviewElement.hide()
            : reviewElement.show();
    }

    /* REVIEW FEATURE End------------------------------------------------------------------------------------------------- */

    /**
     * CHARACTER COUNTER
     * Character counter for text areas
     * -------------------------------------------------------------------------------------------------
     */
    function initCharacterCounter() {
        $('.eforms-field textarea').each(function() {
            let field = $(this);
            let maxlength = field.attr('maxlength');
            let charCounter = field.nextAll('.charCounter');

            // Show initial max length for each textarea
            charCounter.find('.max-count').html(maxlength);

            // On input, update number of characters entered
            field.on('input', function() {
                let textLength = field.val().length;
                charCounter.find('.remaining-count').html(textLength);
            });
        });
    }
    /* CHARACTER COUNTER End------------------------------------------------------------------------------------------------- */

    /**
     * FIELD RESTRICTION
     * Restrict multiple select checkboxes
     * -------------------------------------------------------------------------------------------------
     */
    function hasReachedLimit(field) {
        let fieldName = field.attr('name');
        let limit = field.closest('.eforms-field').data('field-restriction');

        if (
            limit &&
            $('input[name=' + fieldName + ']:checked').length > limit
        ) {
            return true;
        }

        return false;
    }
    /* FIELD RESTRICTION End------------------------------------------------------------------------------------------------- */

    /**
     * DATE PICKER
     * Add date picker UI to input elements.
     * -------------------------------------------------------------------------------------------------
     */
    function initDatePicker(settings) {
        // Set language for date picker.
        $.datetimepicker.setLocale(settings.language);

        // Add date pickers.
        $('input[class*="date"]').each(function() {
            $(this).datetimepicker({
                format: $(this)
                    .data('date-format')
                    .replace(/m+/g, 'i')
                    .replace(/H+/g, 'H')
                    .replace(/d+/g, 'd')
                    .replace(/M+/g, 'm')
                    .replace(/y+/g, 'Y'),
                step: 10,
                timepicker:
                    $(this)
                        .data('date-format')
                        .indexOf('HH:mm') >= 0
            });
        });
    }
    /* DATE PICKER End------------------------------------------------------------------------------------------------- */

    /**
     * PRINT FORMS
     * Methods to help when printing forms
     * -------------------------------------------------------------------------------------------------
     */
    // Disable fields we only want printed
    function disablePrintFields() {
        $('.print-input input').prop('disabled', true);
    }

    // Add print icon to print btn
    function updatePrintButton() {
        let text = $('#submitButton').text();
        $('#submitButton')
            .html(text + "<i class='icon icon-print'></i>")
            .addClass('button--icon-right');
    }

    // Print helper - so we don't print textareas
    function copyToTextareaPrint(field) {
        let textarea = $('[data-textarea-print-id="' + field.attr('id') + '"]');
        textarea.text(field.val());
    }
    /* PRINT FORMS End------------------------------------------------------------------------------------------------- */

    /**
     * FORM BRANCHING
     * Initialise Form branching
     * -------------------------------------------------------------------------------------------------
     */
    function initFormBranchingAndValidation($form, settings) {
        // Setup mutation observer
        let MutationObserver =
            window.MutationObserver ||
            window.WebKitMutationObserver ||
            window.MozMutationObserver;

        let observer = new MutationObserver(mutationCallBack);

        // Listen for input changes
        $('.eforms-field *:input').change(function() {
            let input = $(this);

            if (input.is('textarea')) {
                copyToTextareaPrint(input);
            }

            if (input.is(':checkbox') && hasReachedLimit(input)) {
                input.prop('checked', false);
                updateReviewValues(input, false);
            } else {
                updateReviewValues(input, false);
            }

            if (input.is('#your_address__postcode')) {
                // setup observer so we know when Vue has updated address values
                setObserver(
                    '.address-dropdown',
                    { attributes: true },
                    observer
                );
            }

            if (input.attr('id')) {
                if (input.attr('id').toLowerCase().includes('datetime')) {
                    const id = input.attr('id').includes('-singleday-check') ? input.attr('id').slice(0, -16) : input.attr('id');
                    const field = $(`#${id}`);
                    setTimeout(() => {
                        if (!field.value) {
                            runValidation(field, null, null);
                            updateReviewValues(field, false);
                        }
                    }, 100);
                    // setup observer so we know when Vue has updated dateTime values
                    setObserver(`#${id}`, { attributes: true }, observer);

                }
            }
        });

        function setObserver(target, config, observer) {
            let observerTarget = document.querySelector(target);

            if (!observerTarget) return 'No Target found';
            observer.observe(observerTarget, config);
        }

        function mutationCallBack(mutationList) {
            mutationList.forEach(mutation => {
                if (mutation.type === 'attributes') {
                    if (mutation.target === document.querySelector('#datetime')) {
                        runValidation($(mutation.target), null, null);
                        updateReviewValues($(mutation.target), false);
                    } else if (mutation.target === document.querySelector('.address-dropdown')) {
                        updateAddressValues();
                    }
                }
            });
        }

        // Update postcode lookup address on review page
        function updateAddressValues() {
            if (!$('.address-dropdown').hasClass('updating')) {
                $("input[id^='your_address__']").map(function() {
                    updateReviewValues($(this), false);
                });
            }

            $('.address-dropdown').on('change', () => {
                $("input[id^='your_address__']").map(function() {
                    updateReviewValues($(this), false);
                })
            })
        }

        // Disabled by default so enable it
        $('#submitButton').prop('disabled', false);

        $form.validate({
            errorElement: 'div'
        });

        var resetPagesVisible = function() {
            var allPages = $('.eforms-page.conditionally-visible');
            var currentPage = $(
                '.eforms-page.conditionally-visible:visible:first'
            );
            var curIndex = -1;
            var reviewFeatureEnabled = $('.review-feature').data(
                'reviewFeature'
            );
            var isLastPage =
                $('.eforms-page.conditionally-visible:visible').nextAll(
                    '.eforms-page.conditionally-visible:first'
                ).length == 0;

            for (var i = 0; i < allPages.length; i++) {
                if (allPages[i].id == currentPage.attr('id')) {
                    curIndex = i;
                }
            }

            if (curIndex > 0) {
                $('#previousPageButton').show();
            }

            if (curIndex < allPages.length - 1 || reviewFeatureEnabled) {
                $('#nextPageButton').show();
                $('#submitButton').hide();
                $('#recaptcha').hide();
            } else if (curIndex == allPages.length - 1) {
                $('#nextPageButton').hide();
                $('#submitButton').show();
                settings.printable
                    ? $('#recaptcha').hide()
                    : $('#recaptcha').show();
            }

            // toggle class if last page before review
            isLastPage && reviewFeatureEnabled
                ? $('#nextPageButton').addClass('last-page-before-review')
                : $('#nextPageButton').removeClass('last-page-before-review');

            $('#pagesTab li').hide();
            $('#pagesTab li.conditionally-visible').show();
        };
        /* FORM BRANCHING End------------------------------------------------------------------------------------------------- */

        /**
         * CONDITIONAL FIELDS
         * Write JSON of field condition infos
         * -------------------------------------------------------------------------------------------------
         */
        var conditions = settings.conditions;
        var condFieldNames = {};

        if (conditions) {
            var items = [];
            if (conditions['fields']) {
                items = items.concat(conditions['fields']);
            }
            if (conditions['pages']) {
                items = items.concat(conditions['pages']);
            }
            for (var i = 0; i < items.length; i++) {
                var item = items[i];
                var condFieldName = item['condname'];
                if (!condFieldNames[condFieldName]) {
                    condFieldNames[condFieldName] = true;
                }
            }
        }

        for (var condFieldName in condFieldNames) {
            var condField = $('.eforms-field *[name="' + condFieldName + '"]');
            if (condField.length == 0) continue;
            var eventType = 'change';

            condField.bind(eventType, function() {
                let reviewFeatureEnabled = $('.review-feature').data('reviewFeature');

                if (conditions && conditions['fields']) {
                    var fields = conditions['fields'];

                    for (var i = 0; i < fields.length; i++) {
                        var field = fields[i];
                        var condFieldName = field['condname'];

                        if ($(this).attr('name') != condFieldName) continue;

                        var name = field['name'];
                        var targetField = $('.eforms-field *[name="' + name + '"]');

                        if (targetField.length == 0) {
                            targetField = $('.eforms-fieldgroup[name="' + name + '"]');
                        }

                        if (targetField.length == 0) {
                            targetField = $(`.eforms-text#${name}`);
                        }

                        if (targetField.length == 0) continue;

                        var targetContainer = targetField.parents('.eforms-field');

                        if (targetContainer.length == 0) {
                            targetContainer = targetField;
                        }

                        // var targetContainerParent = targetContainer.parent();
                        let targetContainerParent = targetContainer.parent();

                        // Set targetContainerParent as the targetField when showing/hiding field groups.
                        if (targetField.selector.indexOf('fieldgroup') >= 0) {
                            targetContainerParent = targetField;
                        }

                        var type = field['condtype'];
                        var condFieldValue = field['condvalue'];
                        var condNegated = field['condnegated'];
                        var curSelectedValue = $(this).val();

                        if ($(this).is('input') && $(this).attr('type') == 'radio') {
                            curSelectedValue = $('.eforms-field *[name="' + condFieldName + '"]:radio:checked').val();
                        }

                        if (type == 'visibility') {
                            if ((!condNegated && condFieldValue == curSelectedValue) || (condNegated && condFieldValue != curSelectedValue)) {
                                targetContainer.removeClass('eforms-field--error');
                                targetContainerParent.show();
                            } else {
                                clearFieldValues(targetField);
                                targetContainerParent.hide();
                            }
                        }

                        if (reviewFeatureEnabled) {
                            toggleConditionalReviewEl(targetField);
                        }
                    }

                    var pages = conditions['pages'];
                    for (var i = 0; i < pages.length; i++) {
                        var page = pages[i];
                        var condFieldName = page['condname'];
                        if ($(this).attr('name') != condFieldName) continue;

                        var pageIndex = page['index'];
                        var targetPage = $('#page' + pageIndex);
                        var type = page['condtype'];
                        var condFieldValue = page['condvalue'];
                        var condNegated = page['condnegated'];
                        var curSelectedValue = $(this).val();
                        if (
                            $(this).is('input') &&
                            $(this).attr('type') == 'radio'
                        ) {
                            curSelectedValue = $(
                                '.eforms-field *[name="' +
                                    condFieldName +
                                    '"]:radio:checked'
                            ).val();
                        }

                        if (type == 'visibility') {
                            if (
                                (!condNegated &&
                                    condFieldValue == curSelectedValue) ||
                                (condNegated &&
                                    condFieldValue != curSelectedValue)
                            ) {
                                targetPage.addClass('conditionally-visible');

                                if (reviewFeatureEnabled) {
                                    $(
                                        ".reviewPage[data-page-id='" +
                                            targetPage.attr('id') +
                                            "']"
                                    ).show();
                                }

                                $(
                                    '#pagesTab li:nth-child(' +
                                        (pageIndex + 1) +
                                        ')'
                                ).addClass('conditionally-visible');
                            } else {
                                targetPage.removeClass('conditionally-visible');

                                if (reviewFeatureEnabled) {
                                    $(
                                        ".reviewPage[data-page-id='" +
                                            targetPage.attr('id') +
                                            "']"
                                    ).hide();
                                }

                                $(
                                    '#pagesTab li:nth-child(' +
                                        (pageIndex + 1) +
                                        ')'
                                ).removeClass('conditionally-visible');
                            }
                            resetPagesVisible();
                        }
                    }
                }
            });

            condField.trigger(eventType);
        }

        /**
         * Clear the value in target field(s), used with conditional fields.
         */
        function clearFieldValues(targetField) {
            let fields;

            if (targetField.selector.indexOf('fieldgroup') >= 0) {
                const fields = document.querySelectorAll(`${targetField.selector} input, ${targetField.selector} textarea, ${targetField.selector} select`)
                fields.forEach((field) => {
                    // If field is datepicker then reset the whole datepicker.
                    if (field.id.match(/datetime/i) && field.parentNode.classList.contains('vs-datepicker__hidden-input')) {
                        resetDatepicker(field.id);
                    } else if (field.type === 'radio' || field.type === 'checkbox') {
                        field.checked = false;
                    } else {
                        field.value = '';
                    }
                })
            } else {
                fields = document.querySelectorAll(targetField.selector)
            }

            if (fields) {
                fields.forEach((field) => {
                    let fieldError;

                    if (field.id) {
                        fieldError = document.querySelector(`.${field.id}`)
                    }

                    // If field is datepicker then reset the whole datepicker.
                    if (field.id.match(/datetime/i) && field.parentNode.classList.contains('vs-datepicker__hidden-input')) {
                        resetDatepicker(field.id);
                    } else if (field.type === 'radio' || field.type === 'checkbox') {
                        field.checked = false;
                    } else {
                        field.value = '';
                        field.parentNode.parentNode.classList.remove('eforms-field--error', 'eforms-field--valid')
                    }

                    // Remove field error.
                    if (fieldError) {
                        fieldError.remove();
                    }
                })
            }
        }

        // Reset the datepicker fields.
        function resetDatepicker(dataId) {
            const datepicker = document.querySelector(`[data-id="${dataId}"]`);
            const datepickerReset = datepicker.querySelector('.vs-datepicker__reset');
            datepickerReset.click();
        }

        /**
         * In order not to show page tab for script-disabled clients, show the tabs by script if exits.
         */
        if ($('#pagesTab')) {
            $('#pagesTab').show();
        }

        /**
         * Hide all the pages except of the first page
         */
        $('.eforms-page').each(function() {
            $(this).hide();
        });
        if ($('.eforms-page.conditionally-visible').length) {
            $('.eforms-page.conditionally-visible:first').show();
        }

        resetPagesVisible();
        /* CONDITIONAL FIELDS End------------------------------------------------------------------------------------------------- */

        /**
         * REAL-TIME VALIDATION
         * Real-time ajax-based single field validation
         * -------------------------------------------------------------------------------------------------
         */
        // get all form fields
        var $fields = $('.eforms-field *:input').not('.date-wrapper input');
        var $checkboxRadioFields = $('.eforms-field *:input:checkbox, .eforms-field *:input:radio').not('.date-wrapper input');

        // Run validation on blur
        $fields.blur(function() {
            runValidation($(this), null, null);
        });

        // Run validation on change for checkboxes and radio buttons.
        // Needs to be done separately due to Safari bug (ORG3-3150).
        $checkboxRadioFields.change(function() {
            runValidation($(this), null, null);
        });

        // Check if there are any error messages left on the page
        // remove the feedback panel
        function checkForErrors() {
            let errFields = $fields
                .closest('.eforms-field')
                .filter('.eforms-field--error');

            if (
                errFields.length === 0 &&
                $('#captcha-error').css('display') === 'none' &&
                $('#feedbackPanel')
            ) {
                $('#feedbackPanel').hide();
            }
        }

        /**
         * Checks radio groups and checkboxes for -other field
         * Runs validation for each field on form submit or after keyup/blur
         * @param  {Object} $currentFieldObj Jquery object for the current field
         * @param  {string} currentFieldName Field name of submitted form field
         * @param  {Object} submittedFieldData Error Object returned from server when form submitted
         */
        function runValidation(
            $currentFieldObj,
            currentFieldName,
            submittedFieldData
        ) {

            if (currentFieldName) {
                $currentFieldObj = $('[name="' + currentFieldName + '"]');
            }

            // on keyup, post field name/value for ajax validation
            var params = {};
            var fieldName = $currentFieldObj.attr('name');
            var fieldType = $currentFieldObj.attr('type');
            var fieldValue = $currentFieldObj.val();

            if (fieldType != 'Radio' && fieldType !== 'checkbox') {
                // Set the field name and value if the field is part of the datepicker.
                if (fieldName === undefined && $currentFieldObj.attr('id') && $currentFieldObj.attr('id').toLowerCase().includes('datetime')) {

                    if ($currentFieldObj.attr('id').includes('startdate') || $currentFieldObj.attr('id').includes('enddate') ||
                        $currentFieldObj.attr('id').includes('starttime') || $currentFieldObj.attr('id').includes('endtime') ||
                        $currentFieldObj.attr('id').includes('reset')) {
                        fieldName = $currentFieldObj.attr('id').substr(0, $currentFieldObj.attr('id').lastIndexOf('-'));
                    } else {
                        fieldName = $currentFieldObj.attr('id');
                    }
                    fieldValue = document.querySelector(`#${fieldName}`).value;
                }
            }


            var $fieldWrapper = $(
                $currentFieldObj.closest('[data-eforms-validate-type]')
            );
            var otherSuffix = '-other';
            var validationType = checkValidationType($fieldWrapper);

            // Radio groups and checkboxes have an option for showing a textfield if users wish to provide a different value
            // than is provided through the checkboxes/radio buttons. This value is always named <fieldName>-other and will only
            // be validated correctly over Ajax if both the field that enables/disables the '-other' textfield as well as the
            // '-other' textfield itself is submitted.
            if (fieldName && fieldName.endsWith(otherSuffix)) {
                var prevFieldName = fieldName.substring(
                    0,
                    fieldName.length - otherSuffix.length
                );
                // check if the radio/checkbox that enables this '-other' field is checked
                var prevField = $(
                    '.eforms-field *:input[name=' +
                        prevFieldName +
                        '][value=-other]:checked'
                );
                if (prevField.length) {
                    params[fieldName] = fieldValue;
                    params[prevFieldName] = otherSuffix;
                }
            } else if (fieldName && fieldType === 'checkbox') {
                var checked = $(
                    '.eforms-field *:input[name=' + fieldName + ']:checked'
                );
                if (checked.length > 0) {
                    var values = [];
                    checked.each(function(index) {
                        values[index] = $(this).val();
                    });
                    params[fieldName] = values;
                } else {
                    params[fieldName] = '';
                }
            } else {
                params[fieldName] = fieldValue;
            }

            if (params.length === 0) {
                // No fields to validate
                return;
            }

            if (currentFieldName && submittedFieldData) {
                populateErrorList(
                    submittedFieldData,
                    validationType,
                    $fieldWrapper,
                    $currentFieldObj,
                    true,
                    function() {
                        checkForErrors();
                    }
                );
            } else {
                $.post(
                    settings.ajaxValidationUrl,
                    params,
                    function(data) {
                        populateErrorList(
                            data,
                            validationType,
                            $fieldWrapper,
                            $currentFieldObj,
                            false,
                            function() {
                                checkForErrors();
                            }
                        );
                    },
                    'json'
                );
            }
        }

        /**
         * Checks whether the input validation type is inline or group field
         * @param  {Object} $fieldWrapper Object that wraps the current field
         * @returns {string} Validation type for current field
         */
        function checkValidationType($fieldWrapper) {
            // Check if inline or group of fields and populate error list
            var $fieldWrapperValType = $fieldWrapper.attr(
                'data-eforms-validate-type'
            );
            var valType;

            switch ($fieldWrapperValType) {
                case 'inline':
                    valType = 'inline';
                    break;
                case 'group':
                    valType = 'group';
                    break;
                default:
                    valType = 'null';
            }
            return valType;
        }

        /**
         * Gets current fields error list
         * Checks whether or not the form has been submitted and runs update error list function
         * If there are errors, display error list element
         * Otherwise, remove highlight and list
         * @param  {Object} data Error object returned from server
         * @param  {string} validationType Current fields validation type
         * @param  {Object} $fieldWrapper Object that wraps the current field
         * @param  {Object} $currentFieldObj Current field object
         * @param  {boolean} formSubmitted Whether the form has been submitted or not
         */
        function populateErrorList(
            data,
            validationType,
            $fieldWrapper,
            $currentFieldObj,
            formSubmitted,
            callback
        ) {
            var count = 0;
            var $errorList;
            if (validationType === 'group') {
                $errorList = $fieldWrapper
                    .closest('[data-eforms-group]')
                    .find('[data-eforms-validation-errors]');
            } else {
                $errorList = $fieldWrapper.find(
                    '[data-eforms-validation-errors]'
                );
            }

             if (!$.isEmptyObject(data)) {
                //if the form has been submitted, update the error list
                //otherwise update error list for individual field
                if (formSubmitted) {
                    count = updateErrorList(
                        $errorList,
                        data,
                        data.name,
                        $currentFieldObj,
                        validationType,
                        count
                    );
                } else {
                    for (var errorKey in data) {
                        if (
                            data.hasOwnProperty(errorKey) &&
                            $currentFieldObj.attr('type') !== 'checkbox' &&
                            $currentFieldObj.attr('type') !== 'radio'
                        ) {
                            count = updateErrorList(
                                $errorList,
                                data[errorKey],
                                errorKey,
                                $currentFieldObj,
                                validationType,
                                count
                            );
                        }
                    }
                }

                // show or hide errorlist if there are errors
                if (count > 0) {
                    $errorList.show();
                } else {
                    $errorList.hide();
                }
            } else {
                // Remove styling and hide errorlist for each validation type
                switch (validationType) {
                    case 'inline':
                        $($currentFieldObj)
                            .closest('.eforms-field')
                            .removeClass('eforms-field--error')
                            .addClass('eforms-field--valid');
                        $errorList.hide();
                        break;
                    case 'group':
                        $($currentFieldObj)
                            .closest('.eforms-field')
                            .removeClass('eforms-field--error')
                            .addClass('eforms-field--valid');
                        $($errorList)
                            .find('li.' + $currentFieldObj.attr('id'))
                            .remove();
                        if ($($errorList).children().length === 0) {
                            $errorList.hide();
                        }
                        break;
                    default:
                        $($currentFieldObj)
                            .closest('.eforms-field')
                            .removeClass('eforms-field--error')
                            .addClass('eforms-field--valid');
                        $errorList.hide();
                        break;
                }
            }
            callback();
        }

        /**
         * Adds error message from server to the fields error list
         * Highlights the error and adds to the count.
         * @param  {Object} $errorList Jquery object ul element for error list
         * @param  {Object} errorMessage Error object returned from server
         * @param  {string} errorKey Name of the field with the error
         * @param  {Object} $currentFieldObj Current field object
         * @param  {string} validationType Current fields validation type
         * @param  {number} count Number of error messages displayed
         */
        function updateErrorList(
            $errorList,
            errorMessage,
            errorKey,
            $currentFieldObj,
            validationType,
            count
        ) {
            let fieldId = $currentFieldObj.attr('id')
            // remove previous error messages from error list
            if (validationType !== 'group') {
                $errorList.empty();
            }
            if (errorKey == 'datetime' || errorKey.endsWith('DateTime')) {
                errorKey = errorKey.split('-')[0]
                fieldId = fieldId.split('-')[0]
                $(`[id$='${errorKey}']`)
                    .closest('.form-group')
                    .addClass('eforms-field--error');
            }
            //highlight field
            $(`[id$='${errorKey}'], input[name='${errorKey}']`)
                .closest('.eforms-field')
                .addClass('eforms-field--error')
                .removeClass('eforms-field--valid');

            // If field is in group then remove any previous error messages before adding the new one.
            if (validationType === 'group' && $($errorList).find(`li.${fieldId}`).length === 1) {
                $(`li.${fieldId}`).remove()
            }
            // add error message to error list
            $errorList.append(`<li class="${fieldId}"><span>${errorMessage.localizedMessage}</span></li>`);
            count++;
            return count;
        }

        /* REAL-TIME VALIDATION End------------------------------------------------------------------------------------------------- */

        /**
         * FORM BUTTON LOGIC
         * Form buttons - next, previous, update, submit
         * -------------------------------------------------------------------------------------------------
         */

        /**
         * Prev button - Update UI
         */
        $('#previousPageButton').click(function () {
            let reviewFeatureEnabled = $('.review-feature').data(
                'reviewFeature'
            );
            let currentPage = $('.eforms-page.conditionally-visible:visible');
            let prevPage =
                currentPage.length > 0
                    ? currentPage.prevAll(
                          '.eforms-page.conditionally-visible:first'
                      )
                    : null;
            let lastPage = $('.eforms-page.conditionally-visible:last');

            if (currentPage.length === 0 && reviewFeatureEnabled) {
                $('#nextPageButton').addClass('last-page-before-review');
            } else {
                $('#nextPageButton').removeClass('last-page-before-review');
            }

            // toggle correct pages
            togglePrevFormPage(currentPage, prevPage, lastPage);

            // toggle correct elements
            togglePrevPageElements(prevPage, lastPage);
        });

        function togglePrevFormPage(currentPage, prevPage, lastPage) {
            let lastPageIndex = parseInt(
                lastPage.attr('id').replace(/^page/, '')
            );

            if (isReviewPage(currentPage)) {
                $('.review-feature').hide();
                lastPage.show();
                updateReviewPagesMenu(lastPageIndex);
            } else {
                prevPage.show();
                currentPage.hide();
                updatePagesMenu(currentPage, prevPage);
            }

            scrollToTop();
        }

        function togglePrevPageElements(prevPage, lastPage) {
            let prevPageIndex = prevPage
                ? parseInt(prevPage[0].id.replace(/^page/, ''))
                : null;
            let lastPageIndex = parseInt(
                lastPage.attr('id').replace(/^page/, '')
            );

            // toggle UI elements
            if (lastPageIndex === 0 || prevPageIndex === 0) {
                $('#previousPageButton').hide();
            }

            $('#nextPageButton').show();
            $('#submitButton').hide();
            $('#recaptcha').hide();
            $('#feedbackPanel').hide();
            $('#captcha-error').hide();
        }

        function isReviewPage(currentPage) {
            let reviewFeatureEnabled = $('.review-feature').data(
                'reviewFeature'
            );
            return currentPage.length == 0 && reviewFeatureEnabled;
        }

        /**
         * Next btn - Check validation, update review fields and update UI
         */
        $('#nextPageButton').click(function () {

            // Disable button to prevent multiple clicks - ORG3-2920.
            $('#nextPageButton').attr('disabled', 'disabled');

            let currentPage = $('.eforms-page.conditionally-visible:visible');
            let params = getRequestParams(currentPage);

            // Update all review field values.
            $('.eforms-field *:input').map(function() {
                updateReviewValues($(this), false);
            });

            // ajax validation
            $.post(
                settings.ajaxValidationUrl,
                params,
                function(data) {
                    if (!$.isEmptyObject(data)) {
                        // update UI if there are errors
                        for (let fieldName in data) {
                            runValidation(null, fieldName, data[fieldName]);
                        }
                        $('#feedbackPanel').show();
                        feedbackPanelHighlight(false);
                    } else {
                        let nextPage = currentPage.nextAll(
                            '.eforms-page.conditionally-visible:first'
                        );
                        // toggle correct pages
                        toggleNextFormPage(currentPage, nextPage);

                        // toggle correct elements
                        toggleNextPageElements(nextPage);
                    }

                    // Re-enable button after the form page has been updated.
                    $('#nextPageButton').removeAttr('disabled');
                },
                'json'
            );
        });

        function toggleNextFormPage(currentPage, nextPage) {
            let currentIndex = parseInt(
                currentPage.attr('id').replace(/^page/, '')
            );

            if (isLastPageBeforeReview()) {
                // Show review feature if its the last page
                $('.review-feature').show();
                updateReviewPagesMenu(currentIndex);
            } else {
                // Go to next page
                nextPage.show();
                updatePagesMenu(currentPage, nextPage);
            }

            currentPage.hide();
            scrollToTop();
        }

        function toggleNextPageElements(nextPage) {
            let reviewFeatureEnabled = $('.review-feature').data(
                'reviewFeature'
            );
            let isLastPage =
                nextPage.nextAll('.eforms-page.conditionally-visible:first')
                    .length == 0;

            if (
                isLastPageBeforeReview() ||
                (isLastPage && !reviewFeatureEnabled)
            ) {
                $('#nextPageButton').hide();
                $('#submitButton').show();
                settings.printable
                    ? $('#recaptcha').hide()
                    : $('#recaptcha').show();
            } else if (isLastPage && reviewFeatureEnabled) {
                $('#nextPageButton').addClass('last-page-before-review');
            }

            $('#previousPageButton').show();
            $('#feedbackPanel').hide();
            $('#captcha-error').hide();
        }

        function isLastPageBeforeReview() {
            return $('#nextPageButton').hasClass('last-page-before-review');
        }

        /**
         * Update button - Update UI and form menu
         */
        $('.button--update').click(function() {
            let goToPageIndex = $(this).data('pageIndex');
            let goToPage = $('#page' + goToPageIndex);
            let lastPage = $('.eforms-page.conditionally-visible:last');
            let lastPageIndex = parseInt(
                lastPage.attr('id').replace(/^page/, '')
            );

            if (goToPageIndex === lastPageIndex) {
                $('#nextPageButton').addClass('last-page-before-review');
            } else {
                $('#nextPageButton').removeClass('last-page-before-review');
            }

            //update menu to remove completed status
            let goToMenuItem = $(
                '#pagesTab li:nth-child(' + (goToPageIndex + 1) + ')'
            );
            goToMenuItem
                .nextAll()
                .filter('.completed')
                .removeClass('completed');

            // toggle UI elements
            if (lastPageIndex === 0 || goToPageIndex === 0) {
                $('#previousPageButton').hide();
            }

            $('.review-feature').hide();
            goToPage.show();
            $('#nextPageButton').show();
            $('#submitButton').hide();
            $('#recaptcha').hide();
            $('#feedbackPanel').hide();
            $('#captcha-error').hide();

            updateReviewPagesMenu(goToPageIndex);
            scrollToTop();
        });

        /**
         * Update form menu
         */
        function updatePagesMenu(currentPage, newPage) {
            let curIndex = parseInt(
                currentPage.attr('id').replace(/^page/, '')
            );
            let newPageIndex = parseInt(
                newPage.attr('id').replace(/^page/, '')
            );
            let prevPage = $('#pagesTab li:nth-child(' + (curIndex + 1) + ')');
            let nextPage = $(
                '#pagesTab li:nth-child(' + (newPageIndex + 1) + ')'
            ).addClass('selected');

            nextPage.addClass('selected');
            nextPage.hasClass('completed')
                ? nextPage.removeClass('completed')
                : '';

            prevPage.removeClass('selected');
            curIndex > newPageIndex
                ? prevPage.removeClass('completed')
                : prevPage.addClass('completed');
        }

        function updateReviewPagesMenu(pageIndex) {
            $('#pagesTab li:nth-child(' + (pageIndex + 1) + ')')
                .toggleClass('selected')
                .toggleClass('completed');
            $('#pagesTab li:last-of-type').toggleClass('selected');
        }

        /**
         * Submit button - event listener
         */
        var valid = false;

        // trigger js validation when submit button is clicked.
        $('#submitButton').on('click', function(e) {
            e.preventDefault();
            if (settings.printable) {
                printForm();
            } else {
                $form.trigger('submit');
            }
        });

        /**
         * Print Button
         */
        function printForm() {
            $('#formContent').print({
                stylesheet: null,
                noPrintSelector: '.no-print',
                iframe: true,
                manuallyCopyFormValues: true
            });
        }

        /**
         * Submit button - Check validation, submit and update UI
         */
        $form.submit(function(e) {
            // disable submit
            $('#submitButton').prop('disabled', true);

            // remove validation warnings.
            $('.eforms-field').removeClass('eforms-field--error');

            // if valid flag is set, page was validated and form can be submitted
            if (valid) {
                return true;
            }

            // prevent form submission as we want to do ajax validation first
            e.preventDefault();

            submitForValidation();
        });

        function submitForValidation() {
            let currentPage = $('.eforms-page.conditionally-visible:visible');
            let params = getRequestParams(currentPage);

            $.post(
                settings.ajaxValidationUrl,
                params,
                function(data) {
                    let feedbackPanel = $('#feedbackPanel');

                    if (!$.isEmptyObject(data)) {
                        for (var fieldName in data) {
                            runValidation(null, fieldName, data[fieldName]);
                        }

                        feedbackPanel.show();
                        feedbackPanelHighlight(false);

                        //show captcha error message when user hasn't filled captcha
                        if (grecaptcha.getResponse() == '') {
                            $('#captcha-error').show();
                        }
                        $('#submitButton').prop('disabled', false);
                    } else if (grecaptcha.getResponse() == '') {
                        $('#captcha-error').show();
                        $('#submitButton').prop('disabled', false);
                    } else {
                        // no error messages
                        feedbackPanel.hide();
                        $('#captcha-error').hide();

                        // set valid flag and resubmit form
                        valid = true;

                        const formData = getFormObj();

                        if (isBregForm && formData['email'] && typeof exponea !== 'undefined') {
                            exponea.identify(
                                {
                                    email_id: formData['email'],
                                },
                                {},
                                () => {},
                                () => {},
                                true,
                            );
                        }

                        if ($('#eforms').data('events')) {
                            $form.submit();
                        } else if ($('#eforms').data('is_marketo')) {
                            submitMarketo();
                        } else {
                            let dataProcessing = false;

                            if ($('#eforms').data('processing')) {
                                dataProcessing = true;
                            }

                            submitWithAjax(dataProcessing);
                        }
                    }
                },
                'json'
            );
        }

        function submitMarketo() {
            MktoForms2.whenRendered((form) => {

                const formData = getFormObj();
                formData['lastReCAPTCHAUserFingerprint'] = formData['g-recaptcha-response'];
                formData['lastRecaptchaEnabledFormID'] = form.getFormElem()[0].id;

                form.addHiddenFields(formData);
                form.submit();
            });
        }

        function submitWithAjax(dataProcessing) {
            // show loader
            const loader = $('.button--submit .spinner-border');
            loader.show();

             // If there's multiple postcode fields then having an empty postcode field (eight international or uk)
            // causes errors in the server side validation this function removes the postcode field that's not
            // used before form submission.
            const addressGroups = document.querySelectorAll('fieldset[name*="address"]');
            addressGroups.forEach((group) => {
                const groupPrefix = group.name
                if (group.querySelector('[id$="postcode_inter"]') && group.querySelector('[id$="postcode"]')) {
                    removeUnusedPostcodeField(groupPrefix);
                }
            })

            if (isBregForm) {
                const dateInputs = document.querySelectorAll('.date');
                if (dateInputs.length > 0) {
                    dateInputs.forEach( el => {
                        if (el.getAttribute('data-format-unix') == 'true') {
                            const timestamp = convertToUnix(el.value);
                            el.value = Number(timestamp);
                        }
                    })
                }
            }

            // replacer function to turn stringified numbers back into numbers
            function replaceDataTypes(key, value) {
              if (value === "true" || value === "Yes") {
                return true;
              } else if (value ==="false" || value === "No") {
                return false;
              } else if (!Number.isNaN(Number(value)) ) {
                return +value
              } else {
                return value
              }
            }

            let formData;

            if (isBregForm) {
                formData = JSON.stringify(getFormObj(), replaceDataTypes);
            } else
            if (dataProcessing) {
                formData = JSON.stringify(getFormObj())
            } else {
                formData = $form.serializeArray();
            }

            const actionUrl = $form.attr('action');
            // NB this is the BREG confirmation URL only
            const confirmationUrl = $form.attr('data-confirmation-url');
            const formContentType = dataProcessing
                ? 'application/json'
                : 'application/x-www-form-urlencoded; charset=UTF-8';
            $.ajax({
                url: actionUrl,
                type: 'post',
                contentType: formContentType,
                data: formData,
                success: response => {
                    loader.hide();
                    window.location = confirmationUrl || response;
                },
                error: jqxhr => {
                    loader.hide();
                    $('#submitButton').prop('disabled', false);
                    valid = false;
                    $('#feedbackPanel').show();
                    feedbackPanelHighlight(true);
                }
            });
        }

        function removeUnusedPostcodeField(groupPrefix) {
            let countrySelectValue;

            const group = document.querySelector(`fieldset[name="${groupPrefix}"]`)
            const countryField = group.querySelector('[id$="country"]');
            const nonUkPostcodeField = group.querySelector('[id$="postcode_inter"]');
            const ukPostcodeField = group.querySelector('[id$="postcode"]');

            if (countryField !== null) {
                countrySelectValue = countryField.value.toLowerCase();
            }

            if (typeof countrySelectValue !== 'undefined' && (countrySelectValue === 'uk' || countrySelectValue === 'gb')) {
                if (nonUkPostcodeField !== null) {
                    nonUkPostcodeField.parentNode.removeChild(nonUkPostcodeField);
                }
            } else {
                if (ukPostcodeField !== null) {
                    ukPostcodeField.parentNode.removeChild(ukPostcodeField);
                }
            }
        }

        function getFormObj() {
            let formObj = {};
            let prefixes = [];

            $('fieldset').each(function(i, fieldset) {
                if (fieldset.name) {
                    prefixes.push(fieldset.name);
                } else if (fieldset.getAttribute('name')) {
                    prefixes.push(fieldset.getAttribute('name'));
                }
            });

            let inputs = $form.serializeArray();

            $.each(inputs, function(i, input) {
                let name = input.name;
                const type = $(`input[name="${name}"][value="${input.value}"]`).attr('type');

                $.each(prefixes, function(i, prefix) {
                    if (name.indexOf(prefix) === 0) {
                        name = name.replace(prefix + '__', '');
                        return;
                    }
                });

                // Only forms NOT going to BREG have their names normalised;
                // BREG form names need to be passed through from the CMS unchanged
                if (!isBregForm && name.includes('_')) {
                    let indices = getUnderscorePositions(name);
                    name = removeUnderscoresAndCapitalise(indices, name);
                    // remove underscores from name
                    const underscoreRegEx = /_/gi;
                    name = name.replace(underscoreRegEx, '');
                }

                // Remove carriage return from value as it causes issues with server side validation.
                let value = input.value.replace(/\r/g, '');

                // Escape double quotes in the input values to prepare it for JSON.
                value = value.replace(/"/g, '\"');

                // Parse date and time field JSON to add it the main form data JSON.
                if (name === 'datetime' || name.endsWith('DateTime')) {
                    if (value) {
                        value = JSON.parse(value)
                    }

                }

                // Add checkbox fields to array within the object
                if (type === "checkbox") {
                    if (formObj.hasOwnProperty(name)) {
                        formObj[name].push(value);
                    } else {
                        formObj[name] = [value];
                    }
                } else {
                    formObj[name] = value;
                }
            });

            /* If postcodeInter field is present in data then change it to postcode so that it can be picked up by the SCRM. */
            // Look for postcodeInter fields in data.
            let matches = [];
            let postcodePrefixes = [];
            for (let key of Object.keys(formObj)) {
                if (key.toLowerCase().endsWith('postcodeinter')) {
                    matches.push(key);
                    postcodePrefixes.push(key.slice(0, -13));
                }
            }

            // Change any "postcodeInter" (e.g. postcodeInter, businessPostcodeInter) keys to "postcode" (e.g. postcode, businessPostcode).
            for (let i = 0; i < matches.length; i++) {
                const oldKey = matches[i];
                const postcodePrefix = postcodePrefixes[i];

                if (formObj[oldKey]) {
                    const newKey = (postcodePrefix !== '') ? `${postcodePrefix}Postcode` : 'postcode';

                    // Copy object property to new key value and delete the old property.
                    delete Object.assign(formObj, { [newKey]: formObj[oldKey] })[oldKey];
                }
            }

            // If otherTitle field has a value then change it to title so that it can be picked up by the SCRM.
            if (formObj.otherTitle != '' && formObj.title === 'other') {
                formObj.title = formObj.otherTitle;
            }
            return formObj;
        }

        // get position of all underscores in name (loop needed for names with multiple underscores)
        function getUnderscorePositions(name) {
            let underscorePositions = [];
            for (let i = 0; i < name.length; i++) {
                if (name[i] === '_') underscorePositions.push(i);
            }

            return underscorePositions;
        }

        // loop through all underscore positions and capitalise following characters
        function removeUnderscoresAndCapitalise(indices, name) {
            indices.forEach(charPosition => {
                let transformedName = '';
                for (let i = 0; i < name.length; i++) {
                    if (i === charPosition + 1) {
                        transformedName += name.charAt(i).toUpperCase();
                    } else {
                        transformedName += name.charAt(i);
                    }
                }

                name = transformedName;
            });

            return name;
        }

        // get params for ajax request
        function getRequestParams(currentPage) {
            let params = {};
            let fieldsOnPage = $(
                '.eforms-page.conditionally-visible:visible .eforms-field:visible *:input'
            );
            let lastPageId = $('.eforms-page.conditionally-visible:last')
                .attr('id')
                .replace(/^page/, '');

            addFormFieldsToParameters(fieldsOnPage, params);

            // add an empty parameter for any group on the current page
            let groupsOnPage = $(
                '.eforms-page.conditionally-visible:visible .eforms-fieldgroup:visible'
            );
            groupsOnPage.each(function() {
                params[$(this).attr('name')] = '';
            });

            // add current page index to parameters
            currentPage.length > 0
                ? (params['currentPage'] = currentPage
                      .attr('id')
                      .replace(/^page/, ''))
                : (params['currentPage'] = lastPageId);

            return params;
        }

        /**
         * Function used to create parameters object containing form fields name/value pairs.
         * The params object can be posted through ajax for validation.
         */
        function addFormFieldsToParameters(fields, params) {
            fields.each(function() {
                var field = $(this);
                var fieldType = field.attr('type');
                var fieldName = field.attr('name');
                var checked = [];
                var checkedSelector =
                    '.eforms-page.conditionally-visible:visible .eforms-field *:input[name="' +
                    fieldName +
                    '"]:checked';

                if (fieldType == 'checkbox') {
                    if (!params[fieldName]) {
                        checked = $(checkedSelector);
                        if (checked.length > 0) {
                            var values = [];
                            checked.each(function(index) {
                                values[index] = $(this).val();
                            });
                            params[fieldName] = values;
                        } else {
                            params[fieldName] = '';
                        }
                    }
                } else if (fieldType == 'radio') {
                    if (!params[fieldName]) {
                        checked = $(checkedSelector);
                        if (checked.length > 0) {
                            params[fieldName] = checked.val();
                        } else {
                            params[fieldName] = '';
                        }
                    }
                } else {
                    params[fieldName] = $(this).val();
                }
            });
        }

        // Scroll the window back to the top of the form.
        var feedbackPanelHighlight = function(isServerErr) {
            //show server error message
            if (isServerErr) {
                $('#inputError').hide();
                $('#submitError').show();
            }

            scrollToTop();
        };

        function scrollToTop() {
            $(window).scrollTop(
                $(settings.formContainerQuerySelector).offset().top
            );
        }

        //hide radio/checkbox other input field
        $('.eforms-field-other').hide();

        // show checkbox other input field when other checkbox has been selected
        $('[data-show-other-checkbox]').change(function() {
            let targetInput = $(this).data('show-other-checkbox');
            let reachedLimit = hasReachedLimit($(this));

            if ($(this).is(':checked') && !reachedLimit) {
                $('#' + targetInput).show();
            } else {
                var parent = document.querySelector(`#${targetInput}`)
                    .parentElement;
                parent.nextElementSibling.style.display = 'none';
                parent.classList.remove('eforms-field--error');
                $('#' + targetInput).hide();
            }
        });

        // show radio other input field when other radiobutton has been selected
        $('[data-show-other-radio]').change(function() {
            let targetInput = $(this).data('show-other-radio');
            if ($(this).val() === '-other') {
                $('#' + targetInput).show();
            } else {
                var parent = document.querySelector(`#${targetInput}`)
                    .parentElement;
                parent.nextElementSibling.style.display = 'none';
                parent.classList.remove('eforms-field--error');
                $('#' + targetInput).hide();
            }
        });

        /** FORM BUTTON LOGIC end ------------------------------------------------------------------------------------------------- */
    }
})(jQuery);
