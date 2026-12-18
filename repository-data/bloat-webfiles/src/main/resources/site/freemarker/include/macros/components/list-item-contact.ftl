<#macro componentListItemContact document>
<article class="card card--contact" data-test="page-contact" aria-label="${document.firstname?html} ${document.lastname?html}" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
    <div class="card__container">
        <@editButton document/>
    <#if document.image??>
        <@hst.link var="contactImageUrl" hippobean=document.image.sm/>
    </#if>
    <div class="card__image" <#if document.image??> style="background-image:url(${contactImageUrl});" </#if> data-test="page-contact-image"></div>
    <h3 class="card__name">${document.firstname?html} ${document.lastname?html}</h3>
    <p class="card__jobtitle <#if !document.department?has_content && !document.summary?has_content>flex-grow-all mb-4<#elseif !document.department?has_content>mb-3 <#else>mb-1</#if>">
        ${document.jobtitle?html}
    </p>
    <#if document.department?has_content>
        <p class="card__department mb-3 <#if !document.summary?has_content>flex-grow-all</#if>">
            ${document.department?html}
        </p>
    </#if>
    <#if document.summary?has_content>
        <p class="card__summary mb-4 flex-grow-all">
            ${limitText(document.summary, 150)}
        </p>
    </#if>

        <div class="card__links">
        <#if document.contactPreference?lower_case=='department'>
            <#-- Show department contact details -->
            <#if document.teamcontactnumber?has_content>
                <a href="tel:${document.teamcontactnumber?replace(' ', '')}" class="button button--icon-right d-block mb-2">
                    <span>
                        <i class="icon icon-phone"></i>
                    </span>

                    ${label("contact", "contact.call")} <span class="sr-only">${document.department} department</span> ${document.teamcontactnumber}
                </a>
            </#if>
            <#if document.teamemail?has_content>
                <a href="mailto:${document.teamemail?html}" class="button button--icon-right d-block button--keyline">
                    <span>
                        <i class="icon icon-email"></i>
                    </span>
                    ${label("contact", "contact.email")} <span class="sr-only">${document.department} department</span>
                </a>
            </#if>
        <#else>
            <#-- Show personal contact details -->
            <#if document.personalnumber?has_content>
                <a href="tel:${document.personalnumber?replace(' ', '')}"  class="button button--icon-right d-block mb-2">
                    <span>
                        <i class="icon icon-phone"></i>
                    </span>
                    ${label("contact", "contact.call")} <span class="sr-only">${document.firstname} ${document.lastname}</span> ${document.personalnumber}
                </a>
            </#if>
            <#if document.email?has_content>
                <a href="mailto:${document.email?html}"  class="button button--icon-right d-block button--keyline d-block">
                    <span>
                        <i class="icon icon-email"></i>
                    </span>
                    ${label("contact", "contact.email")} ${document.firstname} <span class="sr-only"> ${document.lastname}
                </a>
            </#if>
        </#if>
        </div>
    </div>
</article>
</#macro>
