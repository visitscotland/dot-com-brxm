<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.VideoDocument" -->
<#if document??>
    <@documentVideo document=document wrapperClass="background-auto" />
<#elseif editMode>
  <@editModeLabel title="Video Component" />
</#if>
