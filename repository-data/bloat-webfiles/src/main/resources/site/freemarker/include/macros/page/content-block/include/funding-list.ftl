<#macro documentFundingList module>
    <@editButton module.document/>

    <div class="background-auto<#if module.document.background?? && module.document.background != 'auto'> ${bgColor(module.document.background)}</#if> py-lg">
        <div class="container" data-test="page-related-documents">
            <h2 class="mb-4">
                <#if module.title?has_content>
                    ${module.title?html}
                <#else>
                    ${label("funding", "programme.cards.heading")}
                </#if>
            </h2>
            <div class="cards cards--x3">
                <#list module.items as document>
                    <@componentListItemFunding document/>
                </#list>
            </div>
        </div>
    </div>
</#macro>
