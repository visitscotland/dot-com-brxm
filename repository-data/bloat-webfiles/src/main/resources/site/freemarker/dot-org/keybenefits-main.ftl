<#include "../include/imports.ftl">
 <#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.KeyBenefits" -->
<#if document??>
    <@documentKeyBenefits document=document wrapperClass="background-auto" source="landing page" />
<#elseif editMode>
  <@editModeLabel title="Key Benefits Component" />
</#if>
