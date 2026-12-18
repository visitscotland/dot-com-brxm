<#macro formFields formPages isBregForm>
    <div id="formContent">
        <#list formPages as page>
            <div id="page${page_index}" class="eforms-page conditionally-visible">
            <#if (formPages?size > 1)>
                <h3 class="mb-3">${page.label}</h3>
            </#if>
            <#list page.fields as fieldItem>
                <#if fieldItem.type == "fieldgroup">
                    <@formFieldsGroups fieldItem=fieldItem isBregForm = isBregForm/>
                <#else>
                    <@fieldRenderer.renderField field=fieldItem validationType="inline" isBregForm = isBregForm/>
                </#if>
            </#list>
            </div>
        </#list>
    </div>
</#macro>