<#include "../include/imports.ftl">
<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.TwoColumnArticle" -->
<#if document??>

    <article class="pt-5" aria-label="main article">
        <@editButton document.englishArticle.document/>
        <@pageHeader document = document.englishArticle.document />

        <#--  Only use two columns if there's article content in the main document  -->
        <#if (document.mainArticleBlocks?size > 0)>
            <div class="row">
                <div class="col-12 col-lg-6">
                    <@pageContentBlocks blocks = document.englishArticle.document.mainArticleBlocks wrapper="no-wrapper" />
                </div>
                <div class="col-12 col-lg-6">
                    <@pageContentBlocks blocks = document.mainArticleBlocks wrapper="no-wrapper" />
                </div>
            </div>
        <#else>
            <@pageContentBlocks blocks = document.englishArticle.document.mainArticleBlocks wrapper="no-wrapper" />
        </#if>
        <@pageFooter document = document.englishArticle.document />
    </article>

    <@pageMetaData document=document templateType="twocolumn"/>
</#if>
