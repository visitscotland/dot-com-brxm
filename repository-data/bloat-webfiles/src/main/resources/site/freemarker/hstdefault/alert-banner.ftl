<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.AlertBanner" -->
<#if document??>
    <@documentAlertBanner document=document />
<#elseif editMode>
    <@editModeLabel title="Alert Banner" />
</#if>
