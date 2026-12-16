<#include "../include/imports.ftl">
<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.ThankYouPage" -->
<#if document??>
    <article class="pt-5" aria-label="main article">
        <@editButton document/>
        <@pageHeader document = document />
        <@pageContentBlocks blocks = document.mainArticleBlocks wrapper="no-wrapper" />
        <@pageFooter document = document />
        <@pageRelatedDocuments relatedDocuments = document.relatedDocuments />
    </article>

    <@pageMetaData document=document templateType="thankyou"/>
</#if>
