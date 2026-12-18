<#include "../include/imports.ftl">
<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.NewsDocument" -->
<#if document??>
    <article class="pt-5" aria-label="news article">
        <@editButton document/>
        <@pageHeader document = document/>
        <@pageContentBlocks blocks = document.mainArticleBlocks wrapper="wrapper"/>
        <@pageFooter document = document />
        <#if document.contact??>
            <@pageContact document = document.contact wrapperClass="pb-lg" />
        </#if>
        <@pageRelatedDocuments relatedDocuments = document.relatedDocuments />
    </article>

    <@pageMetaData document=document templateType="news"/>

</#if>
