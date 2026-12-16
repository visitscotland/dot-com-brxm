<#include "../include/imports.ftl">

<#if document??>
    <@documentDev document/>
<#elseif editMode>
    <@editModeLabel title="Dev Component" />
</#if>
