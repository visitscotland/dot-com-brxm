<#include "../include/imports.ftl">

<#-- @ftlvariable name="menu" type="org.hippoecm.hst.core.sitemenu.HstSiteMenu" -->
<#if menu??>
<nav class="has-edit-button container">
    <div class="row">
        <div class="col">
            <ul class="">
                <#list menu.siteMenuItems as item>
                    <#if !item.hstLink?? && !item.externalLink??>
                        <#if item.selected || item.expanded>
                            <li class="nav-item active"><span class="nav-link">${item.name?html}</span></li>
                        <#else>
                            <li class="nav-item"><span class="nav-link">${item.name?html}</span></li>
                        </#if>
                        <#else>
                        <#if item.hstLink??>
                            <#assign href><@hst.link link=item.hstLink/></#assign>
                            <#elseif item.externalLink??>
                            <#assign href>${item.externalLink?replace("\"", "")}</#assign>
                        </#if>
                        <#if  item.selected || item.expanded>
                            <li class="nav-item active"><a href="${href}" class="nav-link">${item.name?html}</a></li>
                        <#else>
                            <li class="nav-item"><a href="${href}" class="nav-link">${item.name?html}</a></li>
                        </#if>
                    </#if>
                </#list>
            </ul>
        <@hst.cmseditmenu menu=menu/>
        </div>
    </div>
</nav>
<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<#elseif editMode>
  <@editModeLabel title="Menu Component" />
</#if>
