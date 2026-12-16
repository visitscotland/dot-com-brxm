<#ftl encoding="UTF-8">
<#include "../../include/imports.ftl">

<#--
  Copyright 2015-2016 Hippo B.V. (http://www.onehippo.com)
-->
<#assign core=JspTaglibs ["http://java.sun.com/jsp/jstl/core"] >
<#assign fmt=JspTaglibs ["http://java.sun.com/jsp/jstl/fmt"] >
<#assign hst=JspTaglibs["http://www.hippoecm.org/jsp/hst/core"] >
<#import "eformsrenderfield.ftl" as fieldRenderer>

<#-- @ftlvariable name="form" type="com.onehippo.cms7.eforms.hst.model.Form" -->
<#-- @ftlvariable name="eforms_errors" type="java.util.Map<String, com.onehippo.cms7.eforms.hst.model.ErrorMessage>"-->

<#if form??>

    <@hst.setBundle basename="keys"/>
    <@fmt.message key="recaptcha.publickey" var="recaptchaPublicKey"/>
    <@hst.setBundle basename="processing.layer"/>
    <@fmt.message key="action" var="actionUrl"/>
    <@hst.setBundle basename="formname.events"/>
    <@fmt.message key="form.name" var="eventsForm"/>
    <@hst.setBundle basename="formname.climateActionPlan"/>
    <@fmt.message key="form.name" var="climateActionPlanForm"/>
    <@fmt.message key="form.download.file" var="downloadURL"/>
    <@fmt.message key="form.button.text" var="downloadText"/>
    <@hst.defineObjects />
    <@hst.actionURL var="actionLink"/>

    <#assign isClimateActionPlanForm = "false">
    <#if form.displayName == climateActionPlanForm>
        <#assign isClimateActionPlanForm = "true">
    </#if>

    <#assign nonFepl = "false">
    <#if customActionUrl??>
        <#assign actionUrl = customActionUrl>
        <#assign nonFepl = "true">
    </#if>

    <#assign isMktoForm = "false">
    <#if mktoMunchkinId??>
        <#assign isMktoForm = "true">
    </#if>

    <#assign isBregForm = "false">
    <#if bregCategory?has_content && bregSuccessUrl?has_content>
        <#assign isBregForm = "true">
    </#if>


    <#assign formSpecificErrorExists = "false">
    <#if form.title?has_content>
        <#assign formTitle = form.title?lower_case?replace("[\\s-]+", ".", "r")>
        <@hst.setBundle basename="form.error"/>
        <@fmt.message key=formTitle var="formError"/>
        <#if !formError?starts_with('???')>
            <#assign formSpecificErrorExists = "true">
        </#if>
    </#if>

    <@requireModule key="vs-form" script="true" style="true" />
    <#if isClimateActionPlanForm == "false">
    <div id="${form.name}-container" class="background-gray">
        <div class="container py-lg">
            <div class="row justify-content-center">
                <div class="col-12 col-lg-8 col-xl-7">
    </#if>
                <#if isClimateActionPlanForm == "false" && "${processDone!}" == "true" && afterProcessSuccessText?has_content>
                    <p>${afterProcessSuccessText!}</p>
                </#if>

                <#if form.title?has_content>
                    <#if isClimateActionPlanForm == "true">
                        <h2 class="h2 mb-3">${form.title}</h2>
                    <#else>
                        <h1 class="h2 mb-3">${form.title}</h1>
                    </#if>
                </#if>
                 <#if isClimateActionPlanForm == "true">
                    <#if formIntro?has_content && "${processDone!}" == "true">
                    <#else>
                        <p>${formIntro}</p>
                    </#if>
                </#if>
                <#assign style="display:none;">
                <#if eforms_error?? && (eforms_error?size > 0)>
                    <#assign style="">
                </#if>

                <noscript>
                    <div class="eforms-error-messages">${label("essentials.global", "noscript.message")?html}</div>
                </noscript>

                <div
                    id="feedbackPanel"
                    class="nojs-error eforms-error-messages"
                    style="${style}"
                    aria-live="assertive"
                    role="alert"
                >
                    <h2 class="h4 mb-1" id="feedbackPanel-title">${label("essentials.global", "errors.sorry")?html}</h2>
                    <p id="inputError" class="font-size-xs mb-0">${label("essentials.global", "errors.review")?html}</p>
                    <p id="submitError" class="font-size-xs" style="display:none;">
                        <#if formSpecificErrorExists == "true">
                            ${formError?html}
                        <#else>
                            ${label("essentials.global", "errors.server")?html}
                        </#if>
                    </p>
                </div>
                <#if isMktoForm=="true">
                    <form id="mktoForm_${mktoFormId}" data-mkto_form_id="${mktoFormId}"  style="display:none"></form>
                </#if>
                <vs-form>
                    <#if form.title==eventsForm || isClimateActionPlanForm == "true">
                        <#assign dataEvents="true">
                        <#assign formAction="actionLink">
                    <#else>
                        <#assign dataEvents="false">
                        <#assign formAction=actionUrl>
                    </#if>
                    <#if isMktoForm=="true">
                        <form class="eforms"
                              id="eforms"
                              data-di-form-id="${formTitle}"
                              name="${form.name!}"
                              data-test="eform"
                              data-is_marketo="true" novalidate>
                    <#elseif isClimateActionPlanForm == "true">
                        <form class="eforms js-climate-action-plan-form"
                              id="eforms"
                              data-events="<#if form.displayName==climateActionPlanForm>true<#else>false</#if>"
                              action="<#if form.displayName==climateActionPlanForm>${actionLink}<#else>${actionUrl}</#if>"
                              method="post"
                              name="${form.name!}"
                              data-test="eform" novalidate <#if form.multipart>enctype="multipart/form-data"</#if>>
                    <#else>
                        <form class="eforms"
                              <#if isBregForm=="true">
                              data-confirmation-url="${bregSuccessUrl}"
                              data-isBregForm="true"
                              </#if>
                              id="eforms"
                              data-di-form-id="${formTitle}"
                              data-events="<#if form.title==eventsForm>true<#else>false</#if>"
                              data-processing="${nonFepl}"
                              action="<#if form.title==eventsForm>${actionLink}<#else>${actionUrl}</#if>"
                              method="post"
                              name="${form.name!}"
                              data-test="eform" novalidate <#if form.multipart>enctype="multipart/form-data"</#if>>
                    </#if>
                        <#if isBregForm=="true">
                        <input type="hidden" name="activity_description" value="${bregActivityDescription}"/>
                        <input type="hidden" name="activity_source" value="${bregActivitySource}"/>
                        <input type="hidden" name="consents" value="${consents}"/>
                        <#else>
                        <input type="hidden" name="formType" value="${form.title}" />
                        </#if>
                        <#assign reviewForm = false>
                        <#assign formPages = form.pages>

                        <!-- Check for Review Feature -->
                        <#list formPages as page>
                             <#list page.fields as fieldItem>
                                <#if fieldItem.fieldNamePrefix?has_content && fieldItem.fieldNamePrefix == "review_feature_group">
                                    <#assign reviewForm = true>
                                </#if>
                            </#list>
                        </#list>

                        <!-- Page menu -->
                        <@formPageMenu formPages=formPages reviewForm=reviewForm/>

                        <#if formPages?? && (formPages?size > 0)>
                            <!-- Form fields -->
                            <#if isClimateActionPlanForm == "true" && "${processDone!}" == "true" >
                            <#else>
                            <@formFields formPages=formPages isBregForm = isBregForm />
                        </#if>
                        <!-- Review page -->
                        <#if reviewForm && (formPages?size > 1)>
                            <div class="review-feature" data-review-feature="${reviewForm?then('true', 'false')}" style="display:none">
                                <@reviewPage formPages=formPages/>
                            </div>
                        </#if>

                        <#if isClimateActionPlanForm == "true" && "${processDone!}" == "true">
                            ${afterProcessSuccessText}
                        <#elseif isClimateActionPlanForm == "true">
                            <p>Please read <a href="https://www.visitscotland.org/about-us/website-policies/privacy-notice" rel="noopener" target="_blank">our privacy notice</a> before proceeding. If you are unable to download the tool or wish to receive a copy without registering your details, you can email <a href="mailto:netzeroenquires@visitscotland.com">netzeroenquiries@visitscotland.com</a>.</p>
                        </#if>

                        <#if isClimateActionPlanForm == "true" && "${processDone!}" == "true">
                            <#else>
                            <!-- reCaptcha -->
                            <div class="form-group" id="recaptcha">
                                <div class="g-recaptcha" data-callback="recaptchaCallback" data-sitekey="${recaptchaPublicKey}"></div>
                                <div class="captcha-error" id="captcha-error" style="display: none">
                                    <span>Please complete the captcha</span>
                                </div>
                            </div>
                            </#if>
                        </#if>
                        <!-- Form buttons -->
                        <#if isClimateActionPlanForm == "true">
                                <button class="button button--icon-right<#if document.buttonStyle?? && document.buttonStyle == 'Secondary'> button--keyline</#if> js-submit-and-download" data-downloadFile="${downloadURL}" data-test="download-button" disabled>${downloadText}<i class="icon icon-download"></i></button>
                        <#else>
                            <@formPageButtons formButtons=form.buttons reviewForm=reviewForm/>
                        </#if>
                    </form>
                </vs-form>
    <#if isClimateActionPlanForm == "false">
                </div>
            </div>
        </div>
    </div>
    </#if>
    <#--
        //########################################################################
        //  HEADER CONTRIBUTIONS
        //########################################################################
    -->
<#if isClimateActionPlanForm == "false">
    <#-- Page Meta Data -->
    <#if form.title?has_content>
        <@pageMetaTitle docTitle = form.title/>
    </#if>

    <#if formIntro?has_content>
        <@pageMetaDescription docDescription = formIntro/>
    </#if>

    <#assign docImage>
        <@hst.webfile path="/assets/dist/images/placeholders/og-image-default.png"/>
    </#assign>

    <@pageMetaImage docImage = docImage/>

    <@pageMetaSocial/>

    <#-- Scripts & Styles -->
    <@hst.headContribution keyHint="datalayer" category="gtm">
    <script type="text/javascript">
        dataLayer = [{
            'page_Type': 'form',
        }];
    </script>
    </@hst.headContribution>
</#if>
    <@hst.headContribution keyHint="formValidationCss">
        <link rel="stylesheet" href="<@hst.link path="/js/formcheck/theme/blue/formcheck.css"/>" type="text/css" />
    </@hst.headContribution>

    <@hst.headContribution keyHint="jqueryUICss">
        <link rel="stylesheet" href="<@hst.link path="/css/jquery-ui-1.10.2.custom.min.css"/>" type="text/css" />
    </@hst.headContribution>

    <@hst.headContribution keyHint="jqueryDatetimePickerCss">
        <link rel="stylesheet" href="<@hst.link path="/css/jquery.datetimepicker-2.3.7.min.css"/>" type="text/css" />
    </@hst.headContribution>

    <@hst.headContribution keyHint="jquery">
        <script src="<@hst.link path="/js/jquery-1.9.1.min.js"/>"></script>
    </@hst.headContribution>

    <@hst.headContribution keyHint="jquery-datepicker">
        <script src='<@hst.link path="/js/jquery-ui-1.10.2.custom.min.js"/>'></script>
    </@hst.headContribution>

    <@hst.headContribution keyHint="jquery-datetimepicker">
        <script src='<@hst.link path="/js/jquery.datetimepicker.full-2.3.7.min.js"/>'></script>
    </@hst.headContribution>

    <@hst.headContribution keyHint="formJsValidation">
        <script src='<@hst.link path="/js/jquery-validate-1.1.2.min.js"/>'></script>
    </@hst.headContribution>

    <@hst.headContribution keyHint="formJsValidationHippo">
        <script src='<@hst.link path="/js/jquery-hippo-validate.js"/>'></script>
    </@hst.headContribution>

    <#--  <@hst.headContribution keyHint="formCss">
        <link rel="stylesheet" href="<@hst.link path="/css/eforms.css"/>" type="text/css" />
    </@hst.headContribution>  -->

    <@hst.headContribution keyHint="jqueryPrint">
        <script src='<@hst.link path="/js/jquery.print.min.js"/>'></script>
    </@hst.headContribution>
    <#if isMktoForm=="true">
    <@hst.headContribution keyHint="mktoForms2">
        <script src="${mktoBaseURL}/js/forms2/js/forms2.min.js"></script>
    </@hst.headContribution>
    </#if>

    <script>
        $(function() {
            var ajaxValidationUrl = '<@hst.resourceURL resourceId="validation"/>'.replace(/&amp;/g, '&');

            $('form[name="${form.name}"]').hippoCmsForm({
                formContainerQuerySelector: '#${form.name}-container',
                ajaxValidationUrl: ajaxValidationUrl,
                conditions: ${form.conditionsAsJsonString},
                language: '${hstRequestContext.preferredLocale.language}'
            })
        })
    </script>

    <#if isMktoForm=="true">
        <script>MktoForms2.loadForm("${mktoBaseURL}", "${mktoMunchkinId}", ${mktoFormId});</script>
    </#if>

<#else>
    <div class="container">
        <div class="py-3">
            <pre>Form not set.</pre>
        </div>
    </div>
</#if>

<#if noindex?? && noindex>
    <@pageMetaNoIndex />
</#if>

<@hst.headContribution keyHint="google-recaptcha-script" category="htmlBodyEnd">
    <script src="https://www.google.com/recaptcha/api.js"></script>
</@hst.headContribution>
