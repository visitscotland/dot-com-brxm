<#if editMode>
    <#include "../include/imports.ftl">
    <div class="metadata-picker">
        <div class="metadata-picker__inner">
            Metadata Picker (click to edit)<br/>
            <b>Document selected:</b> <#if document??>${document.title}<#else>none</#if><br/>
        </div>
    </div>
</#if>
