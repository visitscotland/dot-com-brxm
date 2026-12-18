<#include "../include/imports.ftl">

<#-- @ftlvariable name="item" type="com.visitscotland.hippo.org.beans.FundingProgramme" -->
<#-- @ftlvariable name="pageable" type="org.onehippo.cms7.essentials.components.paging.Pageable" -->
<#if pageable?? && pageable.items?has_content>
    <div class="background-tartan py-lg">
        <div class="container" data-test="page-related-documents">
            <h2 class="mb-4">${label("funding", "programme.cards.heading")}</h2>
            <div class="cards cards--x3">
                <#list pageable.items as document>
                    <@componentListItemFunding document/>
                </#list>
            </div>
        </div>
    </div>

<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<#elseif editMode>
  <@editModeLabel title="Funding List Component" />
</#if>
