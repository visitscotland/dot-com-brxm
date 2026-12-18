<#include "../../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.Banner" -->
<#if document??>
    <@documentBannerSplitblock document = document/>
    <#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<#elseif editMode>
    <@editModeLabel title="Banner Component" />
</#if>


<!-- SEO default image --> 
<#assign docImage>
    <#if document?? && document.image??>
        ${hstRequestContext.getHstLinkCreator().create(document.getImage().original, hstRequestContext).toUrlForm(hstRequestContext, true)}
    <#else>
        <@hst.webfile path="/assets/dist/images/placeholders/og-image-default.png"/>
    </#if>
</#assign>

<@pageMetaImage docImage = docImage/>