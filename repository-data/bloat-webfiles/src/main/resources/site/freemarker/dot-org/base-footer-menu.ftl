<#include "../include/imports.ftl">

<#-- @ftlvariable name="menu" type="org.hippoecm.hst.core.sitemenu.HstSiteMenu" -->
<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<#if menu??>
    <nav class="has-edit-button" aria-label="Footer menu">
        <#if menu.siteMenuItems??>
            <ul class="site-footer-menu">
                <#list menu.siteMenuItems as item>
                    <li>
                        <#if item.hstLink??>
                            <#assign href><@hst.link link=item.hstLink/></#assign>
                            <a href="${href}">${item.name?html}</a>
                        <#elseif item.externalLink??>
                            <#assign href>${item.externalLink?replace("\"", "")}</#assign>
                            <a class="link-external" href="${href}">${item.name?html}</a>
                        </#if>
                    </li>
                    <#if item.childMenuItems?has_content>
                        <li>
                            <#list item.childMenuItems as secondLevel>
                                <#if secondLevel.hstLink??>
                                    <#assign secondLevelHref><@hst.link link=secondLevel.hstLink/></#assign>
                                    <a href="${secondLevelHref}">${secondLevel.name?html}</a>
                                <#elseif secondLevel.externalLink??>
                                    <#assign secondLevelHref>${secondLevel.externalLink?replace("\"", "")}</#assign>
                                    <a href="${secondLevelHref}" class="link-external">${secondLevel.name?html}</a>
                                </#if>
                            </#list>
                        </li>
                    </#if>
                </#list>
            </ul>
        </#if>
        <@hst.cmseditmenu menu=menu/>
    </nav>
</#if>
