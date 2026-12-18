<#macro documentDev document>
    <#if document??>
        <@editButton document/>
        <#if document.layout?? && document.layout == "8col">
            <div class="container py-lg" data-test="component-dev" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
                <div class="row justify-content-lg-center mb-4">
                    <div class="col-12 col-lg-8">
        <#elseif document.layout?? && document.layout == "12col">
            <div class="container py-lg" <#if document.anchorId?has_content>id="${document.anchorId?lower_case?replace(' ', '-')}"</#if>>
        <#else>
            <div data-test="component-dev" <#if document.anchorId?has_content>id="${document.anchorId?lower_case?replace(' ', '-')}"</#if>>
        </#if>

        <#if document.heading?has_content || document.description?has_content>
            <#if document.heading?has_content>
                <h2 class="my-0 pb-4" data-test="component-dev-heading">${document.heading}</h2>
            </#if>
            <#if document.description?has_content>
                <p class="mb-4" data-test="component-dev-description">${document.description}</p>
            </#if>
        </#if>
        <#if document.html?has_content>
            <div data-test="component-dev-html">
                ${document.html}
            </div>
        </#if>

        <#if document.layout?? && document.layout == "8col">
                    </div>
                </div>
            </div>
        <#else>
            </div>
        </#if>

    </#if>
</#macro>
