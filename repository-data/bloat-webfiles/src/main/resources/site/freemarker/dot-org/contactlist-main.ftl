<#include "../include/imports.ftl">

<#-- @ftlvariable name="item" type="com.visitscotland.hippo.org.beans.Contact" -->
<#-- @ftlvariable name="pageable" type="org.onehippo.cms7.essentials.components.paging.Pageable" -->
<#if pageable?? && pageable.items?has_content>
    <div class="background-tartan  py-lg">
        <div class="container">
            <h2 class="mb-3">${label("contact", "contacts.title")?html}</h2>
            <div class="row">
                <div class="col-12">
                    <div class="cards cards--x4 cards--contact">
                        <#list pageable.items as document>
                            <@componentListItemContact document/>
                        </#list>
                    </div>
                </div>
                <#if cparam.showPagination>
                    <div class="col-12">
                        <#include "../include/partials/pagination.ftl">
                    </div>
                </#if>
            </div>
        </div>
    </div>

<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<#elseif editMode>
  <@editModeLabel title="Contact List Component" />
</#if>
