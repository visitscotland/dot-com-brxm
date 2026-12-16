<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.Introduction" -->
<#if document??>
    <@documentIntroduction document=document />
<#elseif editMode>
  <@editModeLabel title="Introduction Component" />
</#if>
