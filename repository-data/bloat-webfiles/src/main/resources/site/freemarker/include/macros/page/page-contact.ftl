
<#macro pageContact document wrapperClass="">
     <#if document?? && document.JCRType == 'bloat:Contact'>
        <@hst.setBundle basename="contact"/>
        <div class="container ${wrapperClass}" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
            <div class="row">
                <div class="col col-lg-7">
                    <div class="contact" data-test="page-contact">
                        <div class="row justify-content-around align-items-center">
                            <div class="col-12 col-md-2">
                                <#if document.image??>
                                <@hst.link var="contactImageUrl" hippobean=document.image.sm/>
                                    <div class="contact__image" style="background-image:url(${contactImageUrl});" data-test="page-contact-image"></div>
                                </#if>
                            </div>
                            <div class="col-12 col-md-6">
                                <h2 class="contact__name">${document.firstname?html} ${document.lastname?html}</h2>
                                <p class="contact__jobtitle">${document.jobtitle?html}</p>
                                <#if document.department?has_content>
                                    <p class="contact__department">${document.department?html}</p>
                                </#if>
                            </div>
                            <div class="col-12 col-md-4">
                                <#if document.contactPreference=='Department'>
                                    <#-- Show department contact details -->
                                    <#if document.teamcontactnumber?has_content>
                                        <a href="tel:${document.teamcontactnumber?replace(' ', '')}" class="button button--icon-right d-block mb-2">
                                            <span>
                                                <i class="icon icon-phone"></i>
                                            </span>
                                            <@fmt.message key="contact.call" /> <span clas="sr-only">${document.department} department on</span> ${document.teamcontactnumber}
                                        </a>
                                    </#if>
                                    <#if document.teamemail?has_content>
                                        <a href="mailto:${document.teamemail?html}" class="button button--icon-right button--keyline d-block mb-2">
                                            <span>
                                                <i class="icon icon-email"></i>
                                            </span>
                                            <@fmt.message key="contact.email" />
                                        </a>
                                    </#if>
                                    <#else>
                                    <#-- Show personal contact details -->
                                    <#if document.personalnumber?has_content>
                                        <a href="tel:${document.personalnumber?replace(' ', '')}"  class="button button--icon-right d-block mb-2">
                                            <span>
                                                <i class="icon icon-phone"></i>
                                            </span>
                                            <@fmt.message key="contact.call" /> <span class="sr-only">${document.firstname} ${document.lastname} on </span>${document.personalnumber}
                                        </a>
                                    </#if>
                                    <#if document.email?has_content>
                                        <a href="mailto:${document.email?html}"  class="button button--icon-right button-block button--keyline d-block">
                                            <span>
                                                <i class="icon icon-email"></i>
                                            </span>
                                            <@fmt.message key="contact.email" /> ${document.firstname} <span class="sr-only">${document.lastname}</span>
                                        </a>
                                    </#if>
                                </#if>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </#if>
</#macro>
