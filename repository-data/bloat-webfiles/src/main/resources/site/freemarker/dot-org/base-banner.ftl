<#include "../include/imports.ftl">
<#if document?? && document.JCRType??>
    <#if !document.pageHeadingStyle?? || document.pageHeadingStyle == "Image Banner">
        <#if banner??>
            <@documentBannerSplitblock document = banner.document/>
        <#elseif document.JCRType != "bloat:eventsdocument" && document.JCRType != "bloat:TravelTradeEvent">
            <@pageBanner title=document.title image=document.image />
        </#if>
    </#if>
</#if>

