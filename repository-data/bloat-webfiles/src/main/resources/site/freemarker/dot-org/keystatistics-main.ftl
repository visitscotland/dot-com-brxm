<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.KeyStatistics" -->
<#if document??>
    <@documentKeyStatistics document=document wrapperClass="background-auto" />
<#elseif editMode>
  <@editModeLabel title="Key Statistics Component" />
</#if>
