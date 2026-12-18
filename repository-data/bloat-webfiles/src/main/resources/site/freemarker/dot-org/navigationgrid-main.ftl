<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.NavigationGrid" -->
<#if document??>
    <@documentNavigationGrid document=document wrapperClass="background-auto" />
<#elseif editMode>
  <@editModeLabel title="Navigation Grid Component" />
</#if>
