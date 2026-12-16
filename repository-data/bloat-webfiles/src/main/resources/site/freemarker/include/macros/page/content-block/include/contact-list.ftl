<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->

<#macro documentContactlist module>
<#-- TODO: Rename document -->
    <#if module?? && module.items?has_content>
        <@editButton module.document/>
        <div class="background-auto<#if module.document.background?? && module.document.background != 'auto'> ${bgColor(module.document.background)}</#if> py-lg">

            <div class="container">
                <h2 class="mb-3">
                    <#if module.title?has_content>
                        ${module.title?html}
                    <#else>
                        ${label("contact", "contacts.title")?html}
                    </#if>
                </h2>
                <div class="row">
                    <div class="col-12">
                        <div class="cards cards--x4 cards--contact">
                            <#list module.items as contact>
                                <@componentListItemContact contact/>
                            </#list>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </#if>
</#macro>
