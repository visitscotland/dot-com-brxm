<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.AccordionGroup" -->
<#if document??>
    <@documentAccordionGroup document=document source="landingPage" />
<#elseif editMode>
    <@editModeLabel title="Accordion Group Component" />
</#if>
