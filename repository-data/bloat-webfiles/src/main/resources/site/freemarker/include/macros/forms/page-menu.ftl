<#macro formPageMenu formPages reviewForm>
     <#if formPages?? && (formPages?size > 1)>
        <ol id="pagesTab" class="eforms-pagetab" style="display: none">
            <#list formPages as page>
                <#if page_index == 0>
                    <li class="conditionally-visible selected">${page.label}</li>
                <#else>
                    <li class="conditionally-visible">${page.label}</li>
                </#if>
            </#list>
            <#if reviewForm>
                <li class="conditionally-visible">Review &amp; Submit</li>
            </#if>
        </ol>
    </#if>
</#macro>