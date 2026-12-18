<#include "../../include/imports.ftl">
<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.Banner" -->

<#if document??>
    <@documentBannerCTA document=document />
<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<#elseif editMode>
    <@editModeLabel title="CTA Banner Component" />
</#if>
