<#ftl encoding="UTF-8">
<#include "../../include/imports.ftl">

<#--
Copyright 2015-2016 Hippo B.V. (http://www.onehippo.com)
-->

<#assign core=JspTaglibs ["http://java.sun.com/jsp/jstl/core"] >
<#assign fmt=JspTaglibs ["http://java.sun.com/jsp/jstl/fmt"] >
<#assign hst=JspTaglibs["http://www.hippoecm.org/jsp/hst/core"] >

<#--  @renderField  -->
<#macro renderField field validationType isBregForm>

    <div data-eforms-validate-type="${validationType}" class="<#if field.extraCssClass?has_content>${field.extraCssClass}</#if>">
        <#if field.type == "simpletextfield">
            <div class="eforms-text" id="${field.formRelativeUniqueName}">
                <#if field.label?has_content><h2 class="h5 ${field.styleClass!}">${field.label!?html}</h2></#if>
                <#if field.hint??><p>${convertToHtml(field.hint!)}</p></#if>
            </div>

        <#elseif field.type == "textfield">
            <div class="eforms-field form-group">
                <label class="label ref font-weight-bold" for="${field.formRelativeUniqueName}">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></label>
                <#if field.hint?has_content><p id="${field.formRelativeUniqueName}-hint" class="text-muted mt-0">${convertToHtml(field.hint!?html)}</p></#if>
                <div class="eforms-field__input">
                    <input type="text" id="${field.formRelativeUniqueName}" name="${field.formRelativeUniqueName}" class="form-control ${field.styleClass!}" value="${field.value!}" aria-describedby="${field.formRelativeUniqueName}-hint"
                        <#if (field.length > 0)>size="${field.length}"</#if> <#if (field.maxLength > 0)>maxlength="${field.maxLength?c}"</#if>
                        <#if field.mandatory == true>required</#if>
                    />
                    <span class="error-icon alert-icon no-print"></span>
                    <span class="error-icon tick-icon no-print"></span>
                </div>
            </div>

        <#elseif field.type == "passwordfield">
            <div class="eforms-field form-group">
                <label class="label ref font-weight-bold" for="${field.formRelativeUniqueName}">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></label>
                <#if field.hint?has_content><p id="${field.formRelativeUniqueName}-hint" class="text-muted mt-0">${convertToHtml(field.hint!?html)}</p></#if>
                <div class="eforms-field__input">
                    <input type="password" name="${field.formRelativeUniqueName}" class="form-control ${field.styleClass!}"
                        aria-describedby="${field.formRelativeUniqueName}-hint"
                        <#if (field.length > 0)>size="${field.length}"</#if> <#if (field.maxLength > 0)>maxlength="${field.maxLength?c}"</#if>
                        <#if field.mandatory == true>required</#if>
                    />
                </div>
            </div>

        <#elseif field.type == "postcodefield">
            <div class="eforms-field form-group">
                <label class="label ref font-weight-bold" for="${field.formRelativeUniqueName}">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></label>
                <#if field.hint?has_content><p class="text-muted mt-0">${convertToHtml(field.hint!?html)}</p></#if>
                <div class="eforms-field__input">
                    <vs-lookup
                        id="${field.formRelativeUniqueName}"
                        name="${field.formRelativeUniqueName}"
                        classes="form-control ${field.styleClass!}"
                        @selected-address="setAddress"
                        hint="${convertToHtml(field.hint!?html)}"
                        :required="${field.mandatory?c}"
                        api-key="${label('postcode', 'api.key')?html}"
                    ></vs-lookup>
                    <span class="error-icon alert-icon no-print"></span>
                    <span class="error-icon tick-icon no-print"></span>
                </div>
            </div>

        <#elseif field.type == "textarea">
            <div class="eforms-field form-group">
                <label class="label ref font-weight-bold" for="${field.formRelativeUniqueName}">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></label>
                <#if field.hint?has_content><p id="${field.formRelativeUniqueName}-hint" class="text-muted mt-0">${convertToHtml(field.hint!?html)}</p></#if>
                <div class="eforms-field__input">
                    <textarea id="${field.formRelativeUniqueName}" name="${field.formRelativeUniqueName}" class="form-control ${field.styleClass!}" aria-describedby="${field.formRelativeUniqueName}-hint ${field.formRelativeUniqueName}-chars" cols="${field.cols}" rows="${field.rows}"
                        <#if (field.minLength > 0)>minlength="${field.minLength}"</#if> <#if (field.maxLength > 0)>maxlength="${field.maxLength?c}"</#if>
                        <#if field.mandatory == true>required</#if>
                    >${field.value!}</textarea>
                    <span class="error-icon alert-icon no-print"></span>
                    <span class="error-icon tick-icon no-print"></span>

                    <#if (field.maxLength > 0)>
                        <p class='charCounter text-right no-print text-muted' id="${field.formRelativeUniqueName}-chars">
                            Characters used: <span class="remaining-count">0</span> of <span class="max-count"></span>
                        </p>
                    </#if>
                    <div class="print-helper" data-textarea-print-id="${field.formRelativeUniqueName}">${field.value!}</div>
                </div>
            </div>

        <#elseif field.type == "dropdown">
            <div class="eforms-field form-group">
                <label class="label ref font-weight-bold" for="${field.formRelativeUniqueName}">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></label>
                <#if field.hint?has_content><p id="${field.formRelativeUniqueName}-hint" class="text-muted mt-0">${convertToHtml(field.hint!?html)}</p></#if>
                <div class="eforms-field__input">
                    <select id="${field.formRelativeUniqueName}" name="${field.formRelativeUniqueName}" class="form-control ${field.styleClass!}" aria-describedby="${field.formRelativeUniqueName}-hint"
                        <#if field.mandatory == true>required</#if>
                    >
                        <#--  Loop through options and check if any are selected  -->
                        <#assign hasSelectedOption=false>
                        <#list field.options as option>
                            <#if option.selected>
                                <#assign hasSelectedOption=true>
                            </#if>
                        </#list>

                        <#-- Blank option when the field IS required, but hasn't got a selected value.  -->
                        <#if field.mandatory == true && hasSelectedOption == false>
                            <option value=""><i>Please choose...</i></option>
                        </#if>

                        <#--  Options  -->
                        <#list field.options as option>
                            <option value="${option.value!?html}" <#if option.selected>selected</#if>>${option.text!?html}</option>
                        </#list>
                    </select>
                    <span class="error-icon alert-icon no-print"></span>
                    <span class="error-icon tick-icon no-print"></span>
                </div>
            </div>

        <#elseif field.type == "fileuploadfield">
            <div class="eforms-field form-group">
                <div class="mb-2">
                    <label class="label ref font-weight-bold mb-0" for="${field.formRelativeUniqueName}">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></label>
                    <#if field.hint?has_content><p id="${field.formRelativeUniqueName}-hint" class="text-muted mt-0">${convertToHtml(field.hint!?html)}</p></#if>
                </div>
                <input id="${field.formRelativeUniqueName}" type="file" name="${field.formRelativeUniqueName}" class="form-control-file ${field.styleClass!}"
                    aria-describedby="${field.formRelativeUniqueName}-hint"
                    data-validate="fileSizeAndExtension" data-max-size="${field.maxUploadSize}"
                    data-allowed-extensions="<#if field.fileExtensions?? && (field.fileExtensions?size > 0)>${field.fileExtensions?join(",")}</#if>"
                    <#if field.mandatory == true>required</#if>
                />
            </div>

        <#elseif field.type == "dateandtimefield">
            <div class="eforms-field form-group">
                <div class="label ref font-weight-bold" id="${formatAsId(field.label)}">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></div>
                <#if field.hint?has_content><p class="text-muted mt-0">${convertToHtml(field.hint!?html)}</p></#if>
                <div class="eforms-field__input" role="group" aria-labelledby="${formatAsId(field.label)}">
                    <vs-datepicker
                        id="${field.formRelativeUniqueName}"
                        name="${field.formRelativeUniqueName}"
                        classes="form-control ${field.styleClass!}"
                        :include-time="${field.includetime?c}"
                        :include-end-date="${field.includeEndDate?c}"
                        validation-type="${field.validationRuleLabel}"
                        :labels='{
                            endDate:                    "${label('datetime','datetime.endate')?replace("'", "&apos;")}",
                            endDatePlaceholder:         "${label('datetime','datetime.enddateplaceholder')?replace("'", "&apos;")}",
                            endTime:                    "${label('datetime','datetime.endtime')?replace("'", "&apos;")}",
                            singleDateCheckbox:         "${label('datetime','datetime.singlecheckbox')?replace("'", "&apos;")}",
                            singleDate:                 "${label('datetime','datetime.singledate')?replace("'", "&apos;")}",
                            startDate:                  "${label('datetime','datetime.startdate')?replace("'", "&apos;")}",
                            startDatePlaceholder:       "${label('datetime','datetime.startdateplaceholder')?replace("'", "&apos;")}",
                            startDatePlaceholderSingle: "${label('datetime','datetime.startdateplaceholder.single')?replace("'", "&apos;")}",
                            startTime:                  "${label('datetime','datetime.starttime')?replace("'", "&apos;")}",
                            resetText:                  "${label('datetime','datetime.reset')?replace("'", "&apos;")}",
                        }'
                        @selected-date="removeUpdatingClass"
                        @trigger-change="triggerChange"
                    ></vs-datepicker>
                    <span class="error-icon alert-icon no-print"></span>
                    <span class="error-icon tick-icon no-print"></span>
                </div>
            </div>

        <#elseif field.type == "datefield">
            <div class="eforms-field form-group">
                <label class="label ref font-weight-bold" for="${field.formRelativeUniqueName}">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></label>
                <#if field.hint?has_content><p id="${field.formRelativeUniqueName}-hint" class="text-muted mt-0">${convertToHtml(field.hint!?html)}</p></#if>
                <div class="eforms-field__input">
                    <input id="${field.formRelativeUniqueName}" type="text" name="${field.formRelativeUniqueName}" class="form-control date ${field.styleClass!}" value="${field.value!}" aria-describedby="${field.formRelativeUniqueName}-hint"
                        data-date-format="${field.dateFormat!}"
                        <#if isBregForm=="true">data-format-unix="true"</#if>
                        autocomplete="off"
                        <#if field.mandatory == true>required</#if>
                    />
                    <span class="error-icon alert-icon no-print"></span>
                    <span class="error-icon tick-icon no-print"></span>
                </div>
            </div>

        <#elseif field.type == "radiogroup">
            <div class="eforms-field form-group">
                <div class="mb-2">
                    <p class="label ref font-weight-bold my-0" id="group-${formatAsId(field.label)}">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></p>
                    <#if field.hint?has_content><p class="text-muted mt-0" id="${formatAsId(field.label)}-hint">${convertToHtml(field.hint!?html)}</p></#if>
                </div>
                <div class="eforms-radiogroup" role="radiogroup" aria-labelledby="group-${formatAsId(field.label)}" aria-describedby="${formatAsId(field.label)}-hint">
                    <#list field.fields as radio>
                        <div class="eforms-field-radio">
                            <input type="radio" id="${field.formRelativeUniqueName}${radio?counter}"
                            name="${field.formRelativeUniqueName}" class="${radio.styleClass!}" value="${radio.value!?html}"
                                <#if radio.checked>checked="true"</#if>
                                <#if field.mandatory == true>required</#if>
                                <#if field.allowOther>data-show-other-radio="${field.otherFieldName!}-other-input"</#if>
                            />
                            <label for="${field.formRelativeUniqueName}${radio?counter}"><span>${radio.label!?html}</span></label>
                        </div>
                    </#list>
                    <#if field.allowOther>
                        <div class="eforms-field-radio">
                            <input type="radio" name="${field.formRelativeUniqueName}" id="${field.formRelativeUniqueName}-other" data-other-value-id="${field.otherFieldName!}-value" data-show-other-radio="${field.otherFieldName!}-other-input" class="${field.styleClass!}" value="${field.renderOtherValue!?html}"
                                <#if field.otherValue>checked="true"</#if>
                            />
                            <label for="${field.formRelativeUniqueName}-other"><span>Other</span></label>
                        </div>
                    </#if>
                </div>
                <#if field.allowOther>
                    <div class="form-group eforms-field-other" id="${field.otherFieldName!}-other-input">
                        <input type="text" placeholder="Please specify..."  value="<#if field.otherValue>${field.value!}</#if>" data-other-value-id="${field.otherFieldName!}-value-input" data-field-id="${field.formRelativeUniqueName}" name="${field.otherFieldName!}" class="form-control textfield-other"
                        <#if (field.length > 0)>size="${field.length}"</#if> <#if (field.maxLength > 0)>maxlength="${field.maxLength?c}"</#if> />
                        <span class="error-icon alert-icon no-print"></span>
                        <span class="error-icon tick-icon no-print"></span>
                    </div>
                </#if>
            </div>
        <#elseif field.type == "checkboxgroup">
            <#assign fieldRestriction = 0>
            <#if field.customProperties?? && field.customProperties['limit']??>
                <#assign fieldRestriction=field.customProperties['limit']>
            </#if>
            <div class="eforms-field form-group" data-field-restriction="${fieldRestriction}">
                <div class="mb-2">
                <#if (field.fields?size > 1)>
                    <p id="group-${formatAsId(field.label)}" class="label ref font-weight-bold my-0">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></p>
                </#if>
                    <#if field.hint?has_content><p id="${formatAsId(field.label)}-hint" class="text-muted mt-0">${convertToHtml(field.hint!?html)}</p></#if>
                </div>

                <#if (field.fields?size > 1)>
                    <div class="row" role="group" aria-labelledby="group-${formatAsId(field.label)} ${formatAsId(field.label)}-hint">
                        <#list field.fields as checkbox>
                            <div class="eforms-field-check eforms-field-check__group col-12 col-sm-6 col-md-3 mb-3 col-print-3">
                                <input type="checkbox" id="${checkbox.formRelativeUniqueName}${checkbox?counter}" name="${checkbox.formRelativeUniqueName}" class="${checkbox.styleClass!}" value="${checkbox.value!?html}" <#if checkbox.checked>checked="true"</#if> />
                                <label for="${checkbox.formRelativeUniqueName}${checkbox?counter}"><span>${checkbox.label!?html}</span></label>
                            </div>
                        </#list>
                        <#if field.allowOther>
                            <div class="eforms-field-check eforms-field-check__group col-12 col-sm-6 col-md-3 mb-3 col-print-3">
                                <input type="checkbox" name="${field.formRelativeUniqueName}" data-other-value-id="${field.otherFieldName!}-value" data-show-other-checkbox="${field.otherFieldName!}-input" id="${field.formRelativeUniqueName}-other" class="${field.styleClass!}" value="${field.renderOtherValue!}" <#if field.otherValue>checked="true"</#if> />
                                <label for="${field.formRelativeUniqueName}-other"><span>Other</span></label>
                            </div>
                        </#if>
                    </div>
                    <#if field.allowOther>
                        <div class="form-group eforms-field-other" id="${field.otherFieldName!}-input">
                            <input type="text" placeholder="Please specify..." value="<#if field.otherValue>${field.value!}</#if>" data-other-value-id="${field.otherFieldName!}-value-input" data-field-id="${field.formRelativeUniqueName}"  name="${field.otherFieldName!}" class="form-control textfield-other mt-2"
                                <#if (field.length > 0)>size="${field.length}"</#if>
                                <#if (field.maxLength > 0)>maxlength="${field.maxLength?c}"</#if>
                            />
                            <span class="error-icon alert-icon no-print"></span>
                            <span class="error-icon tick-icon no-print"></span>
                        </div>
                    </#if>

                <#else>

                    <#list field.fields as checkbox>
                        <div class="eforms-field-check">
                            <input type="checkbox" id="${checkbox.formRelativeUniqueName}${checkbox?counter}" name="${checkbox.formRelativeUniqueName}" class="${checkbox.styleClass!}" value="${checkbox.value!?html}" <#if checkbox.checked>checked="true"</#if> />
                            <label for="${checkbox.formRelativeUniqueName}${checkbox?counter}"><span>${checkbox.label!?html}</span> <strong><#if field.mandatory>(required)<#else>(optional)</#if></strong></label>
                        </div>
                    </#list>
                    <#if field.allowOther>
                        <div class="eforms-field-check">
                            <input type="checkbox" name="${field.formRelativeUniqueName}" data-other-value-id="${field.otherFieldName!}-value" data-show-other-checkbox="${field.otherFieldName!}-input" id="${field.formRelativeUniqueName}-other" class="${field.styleClass!}" value="${field.renderOtherValue!}" <#if field.otherValue>checked="true"</#if> />
                            <label for="${field.formRelativeUniqueName}-other">Other</label>
                        </div>
                        <div class="form-group eforms-field-other" id="${field.otherFieldName!}-input">
                            <input type="text" placeholder="Please specify..." value="<#if field.otherValue>${field.value!}</#if>" data-field-id="${field.formRelativeUniqueName}" name="${field.otherFieldName!}" class="form-control textfield-other mt-2"
                                <#if (field.length > 0)>size="${field.length}"</#if>
                                <#if (field.maxLength > 0)>maxlength="${field.maxLength?c}"</#if>
                            />
                            <span class="error-icon alert-icon no-print"></span>
                            <span class="error-icon tick-icon no-print"></span>
                        </div>
                    </#if>
                </#if>
            </div>

        <#elseif field.type == "likert">
            <div class="eforms-field form-group">
                <input type="hidden" name="${field.formRelativeUniqueName}" data-likert="true" data-likert-id="${field.formRelativeUniqueName}"/>
                <div class="mb-3">
                    <label class="label ref font-weight-bold my-0">${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></label>
                    <#if field.hint?has_content><p id="${field.formRelativeUniqueName}-hint" class="text-muted mt-0">${convertToHtml(field.hint!?html)}</p></#if>
                </div>
                <table class="eforms-likert-table" data-likert-id="${field.formRelativeUniqueName}" aria-describedby="${field.formRelativeUniqueName}-hint">
                    <thead>
                        <tr>
                            <th>&nbsp;</th>
                            <#list field.options as option>
                            <th>
                                ${option!?html}
                            </th>
                        </#list>
                        </tr>
                    </thead>
                    <tbody>
                        <#list field.optionsKeyValuePairs as pair>
                        <tr>
                            <td class="eforms-likert-question">${pair.key.label!?html}</td>
                            <#list pair.value as radio>
                            <td>
                                <input type="radio" name="${radio.formRelativeUniqueName}" data-likert="true" data-likert-id="${field.formRelativeUniqueName}" class="${radio.styleClass!}" value="${radio.value!}"
                                    <#if radio.checked>checked="true"</#if>
                                    <#if field.mandatory == true>required</#if>
                                />
                            </td>
                        </#list>
                        </tr>
                        </#list>
                    </tbody>
                </table>
            </div>

        <#elseif field.type == "antispam">
            <#assign cssClass="eforms-field">
            <#if field.extraCssClass?has_content>
                <#assign cssClass="eforms-field">
            </#if>

            <#if field.honeyPot>

            <div class="${cssClass}" <#if !field.extraCssClass?has_content>style="display:none"</#if>>
                <label>${field.label!?html} <#if field.mandatory>(required)<#else>(optional)</#if></label>
                <input type="text" name="${field.formRelativeUniqueName}" class="${field.styleClass}" value="${field.value!}"
                    <#if field.mandatory == true>required</#if>
                />
            </div>

            <#elseif field.slider>
            <div class="${cssClass} form-group">
                <div id="slider"></div>
                <input type="hidden" id="sliderInput" name="${field.formRelativeUniqueName}" value=""
                    <#if field.mandatory == true>required</#if>
                />
                <div id="notSlided" style="display:block">
                    <p>Slide to be able to submit</p>
                </div>
                <div id="slided" style="display:none">
                    <p>You may submit the form</p>
                </div>
            </div>
            <#else>
            ${field.antiSpamType}
            </#if>
        </#if>
        <#if validationType="inline">
            <ul class="eforms-error-list" data-eforms-validation-errors></ul>
        </#if>
    </div>
</#macro>

