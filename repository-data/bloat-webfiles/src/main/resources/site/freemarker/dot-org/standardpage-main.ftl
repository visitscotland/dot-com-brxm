<#include "../include/imports.ftl">
<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.BaseDocument" -->
<#if document?? && document.JCRType??>

    <#if document?? && document.theme?? && document.theme == "eventscotland">
        <@pageESBar />
    </#if>
    <#switch document.JCRType>
        <#case 'bloat:newsdocument'>
            <#include "../hstdefault/newspage-main.ftl">
            <#break>
        <#case 'bloat:eventsdocument'>
            <#include "../hstdefault/eventspage-main.ftl">
            <@eventPage />
            <#break>
        <#case 'bloat:TravelTradeEvent'>
            <#include "../hstdefault/eventspage-main.ftl">
            <@eventPage "traveltrade" />
            <#break>
        <#case 'bloat:standardarticle'>
            <#include "standardarticlepage-main.ftl">
            <#break>
        <#case 'bloat:fundingProgramme'>
            <#include "fundingprogramme-main.ftl">
            <#break>
        <#case 'bloat:Contact'>
            <#include "contactpage-main.ftl">
            <#break>
        <#case 'bloat:thankYouPage'>
            <#include "thankyoupage-main.ftl">
            <#break>
        <#case 'bloat:twoColumnArticle'>
            <#include "twocolumnpage-main.ftl">
            <#break>
        <#default>
    </#switch>
</#if>
