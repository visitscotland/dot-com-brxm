<#include "../include/imports.ftl">

<#--  SEO  -->
<#if title??>
    <@pageMetaTitle docTitle = title?xml/>
</#if>

<#if metaDescription??>
    <@pageMetaDescription docDescription = metaDescription?xml/>
</#if>

<@pageMetaSocial/>


<#--  Dublin Core  -->
<#if dublinCoreSchemaLink??>
    <@hst.headContribution category="SEO" keyHint="hst.seo.schema.dc">
  <link rel="schema.DC" href="${dublinCoreSchemaLink?xml}"/>
    </@hst.headContribution>
</#if>

<#if dublinCoreTermsLink??>
    <@hst.headContribution category="SEO" keyHint="hst.seo.dc.terms">
  <link rel="schema.DCTERMS" href="${dublinCoreTermsLink?xml}"/>
    </@hst.headContribution>
</#if>

<#if dublinCoreCopyrightLink??>
    <@hst.headContribution category="SEO" keyHint="hst.seo.dc.copyright">
  <link rel="DC.rights copyright" href="${dublinCoreCopyrightLink?xml}"/>
    </@hst.headContribution>
</#if>

<#if dublinCoreLanguage??>
    <@hst.headContribution category="SEO" keyHint="hst.seo.dc.language">
  <meta scheme="DCTERMS.RFC3066" name="DC.language" content="${dublinCoreLanguage?xml}"/>
    </@hst.headContribution>
</#if>

<#if dublinCoreTermsCreated??>
    <@hst.headContribution category="SEO" keyHint="hst.seo.dc.terms.created">
  <meta name="DCTERMS.created" content="${dublinCoreTermsCreated?xml}"/>
    </@hst.headContribution>
</#if>

<#if dublinCoreTermsModified??>
    <@hst.headContribution category="SEO" keyHint="hst.seo.dc.terms.modified">
  <meta name="DCTERMS.modified" content="${dublinCoreTermsModified?xml}"/>
    </@hst.headContribution>
</#if>


<#if hstRequest.requestContext.channelManagerPreviewRequest>
  <div>
      <#-- TODO: Hard-coded text. Convert to label-->
      <img src="<@hst.link path="/images/essentials/catalog-component-icons/seo.png"/>"> Click to edit SEO parameters
  </div>
</#if>
