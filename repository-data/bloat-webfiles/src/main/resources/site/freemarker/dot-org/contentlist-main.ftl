<#include "../include/imports.ftl">
<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.ContentList" -->
<#if document??>
    <@documentContentList document=document wrapperClass="background-auto" />
<#elseif editMode>
    <@editModeLabel title="Content List Component" />
</#if>
