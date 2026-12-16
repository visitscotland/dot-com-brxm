<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.StandardArticle" -->
<#if document??>

    <#-- Set the article background colour to gray if embedded form   -->
    <#assign embeddedForm=false />
    <#if document.mainArticleBlocks??>
        <#list document.mainArticleBlocks as block>
            <#if block.type == "include" && block.document?? &&
                    block.document.JCRType == "bloat:DevDocument" && block.document.type == "form">
                <#assign embeddedForm=true />
            </#if>
        </#list>
    </#if>

    <article class="pt-5 has-edit-button<#if embeddedForm> background-gray</#if>" aria-label="main article">
        <#if document.pageHeadingStyle?? && document.pageHeadingStyle == "Minimal Heading">
            <div class="banner__header__text no-image">
                <div class="container">
                    <hgroup class="content-article pb-lg">
                        <h1 class="banner__header__text__title no-image">
                            ${document.title}
                        </h1>
                            <#if document.showSummary?? && document.showSummary == true>
                                <p class="article__summary mb-1 mt-2 font-weight-bold">${document.summary}</p>
                            </#if>
                            <#if document.showReadTime?? && document.showReadTime == true>
                                <div class="article-read-time mt-5">
                                    <p>
                                        <span class="article-read-time__minutes">0</span>
                                        ${label("essentials.global", "read.time")?html}
                                    </p>
                                    <hr/>
                                </div>
                            </#if>
                    </hgroup>
                </div>
            </div>
        </#if>
        <@editButton document/>
        <@pageHeader document = document />

        <#if !document.pageHeadingStyle?? || document.pageHeadingStyle == "Image Banner">
            <@pageSummary document = document />
        </#if>

        <#if pageItems?? && pageItems?has_content>
            <@buildPageItems items=pageItems wrapper="wrapper"/>
        <#else>
            <@pageContentBlocks blocks = document.mainArticleBlocks wrapper="wrapper" />
        </#if>

        <@pageFooter document = document />
        <#if document.contact??>
            <@pageContact document = document.contact wrapperClass="py-lg" />
        </#if>
        <@pageRelatedDocuments relatedDocuments = document.relatedDocuments />
    </article>

    <@pageMetaData document=document templateType="article"/>

    <#if embeddedForm>
        <@hst.headContribution keyHint="datalayer" category="gtm">
            <script type="text/javascript">
                dataLayer = [{
                    'page_Type': 'form',
                }];
            </script>
        </@hst.headContribution>
    </#if>

</#if>
