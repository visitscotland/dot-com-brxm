<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.GalleryDocument" -->
<#if document??>
    <@documentGallery document=document wrapperClass="background-auto" />
<#elseif editMode>
  <@editModeLabel title="Gallery Component" />
</#if>
