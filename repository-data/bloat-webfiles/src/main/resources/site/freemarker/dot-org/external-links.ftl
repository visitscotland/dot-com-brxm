<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.ExternalLinks" -->
<#if document??>
    <@documentExternalLinks document=document wrapperClass="background-auto" />
<#elseif editMode>
  <@editModeLabel title="External Links Component" />
</#if>
