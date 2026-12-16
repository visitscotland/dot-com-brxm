<#include "../include/imports.ftl">
<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.Timeline" -->
<#if document??>
    <article class="timeline-article" aria-label="Timeline article">
        <@editButton document/>
        <@pageHeader document = document />
        <@documentTimeline document=document wrapperClass="background-auto" />

        <#assign downloadURL><@hst.link hippobean=document.download /></#assign>

        <#if document.download?has_content>
            <@pageDownloadPdfModal document = document />
        </#if>

        <@pageRelatedDocuments relatedDocuments = document.relatedDocuments />
        <@pageFooter document = document />
    </article>

    <@pageMetaData document=document templateType="timeline"/>
</#if>
