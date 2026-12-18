<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.Chart" -->
<#if document??>
    <@documentChart document />
<#elseif editMode>
  <@editModeLabel title="Chart Component" />
</#if>
