<#include "../include/imports.ftl">

<#-- @ftlvariable name="item" type="com.visitscotland.hippo.org.beans.StandardArticle" -->
<#-- @ftlvariable name="pageable" type="org.onehippo.cms7.essentials.components.paging.Pageable" -->
<#if pageable?? && pageable.items?has_content>
    <div class="container py-lg">
        <ul>
        <#list pageable.items as item>
            <li>
                <@hst.link var="link" hippobean=item />
                <a href="${link}">
                    <p><#if item.title?? && item.title?length gt 0>${item.title?html}<#else>[No title]</#if></p>
                </a>
            </li>
        </#list>
        </ul>
        <#if cparam.showPagination>
            <#include "../include/partials/pagination.ftl">
        </#if>
  </div>
<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<#elseif editMode>
  <@editModeLabel title="Standard Article List Component" />
</#if>


