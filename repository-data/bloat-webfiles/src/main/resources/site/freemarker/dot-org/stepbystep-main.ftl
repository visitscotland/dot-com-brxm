<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.StepByStep" -->
<#if document??>
    <@documentStepByStep document=document wrapperClass="background-auto" />
<#elseif editMode>
  <@editModeLabel title="Step by Step Component" />
</#if>
