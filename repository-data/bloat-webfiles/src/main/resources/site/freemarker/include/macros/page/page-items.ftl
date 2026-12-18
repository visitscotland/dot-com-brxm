<#include "content-block/article.ftl">
<#include "content-block/image.ftl">
<#include "content-block/include/contact-list.ftl">
<#include "content-block/include/funding-list.ftl">
<#include "content-block/include/news-list.ftl">
<#include "content-block/include/events-list.ftl">
<#include "content-block/include/industry-events-list.ftl">
<#include "content-block/quote.ftl">
<#include "content-block/video.ftl">
<#include "content-block/navigationCard.ftl">

<#macro buildPageItems items wrapper source="standardArticle">
    <#if items??>
        <#if wrapper != 'no-wrapper'>
            <div class="background-auto-wrapper">
        </#if>
            <#list items as item>
                <#if source == "standardArticle" &&
                    item.type != 'bloat:navigationCardCompound' && item.cmsCompound>
                    <div class="background-auto<#if item.document.background?? && item.document.background != 'auto'> ${bgColor(item.document.background)}</#if> py-lg" <#if item.document.anchorId?has_content>id="${formatAsId(item.document.anchorId)}"</#if>>
                </#if>
                <#if item.type == 'bloat:Article'>
                    <@compoundArticle item.document source />
                <#elseif item.type == 'bloat:Image'>
                    <@compoundImage item.document />
                <#elseif item.type == 'bloat:Quote'>
                    <@compoundQuote item.document source />
                <#elseif item.type == 'bloat:Video'>
                    <@compoundVideo item.document source />
                <#elseif item.type == 'bloat:navigationCardCompound'>
                    <@compoundNavigationCard item.document />
                <#elseif item.type == 'bloat:accordionGroup'>
                    <#if source != "accordionItem">
                        <@documentAccordionGroup document=item.document wrapperClass="background-auto" />
                    </#if>
                <#elseif item.type == 'bloat:accordionItem'>
                    <#if source != "accordionItem">
                        <@documentAccordionItem document=item.document itemNumber=item?index source=source />
                    </#if>
                <#elseif item.type == 'bloat:alertBanner'>
                    <@documentAlertBanner document=item.document />
                <#elseif item.type == 'bloat:bannerdocument'>
                    <@documentBannerCTA document=item.document />
                <#elseif item.type == 'bloat:chart'>
                    <@documentChart item.document />
                <#elseif item.type == 'bloat:ContactList'>
                    <@documentContactlist module=item/>
                <#elseif item.type == 'bloat:contentList'>
                    <@documentContentList document=item.document wrapperClass="background-auto" />
                <#elseif item.type == 'bloat:DevDocument'>
                    <@documentDev item.document />
                <#elseif item.type == 'bloat:download'>
                    <div class="background-download background-auto py-lg<#if item.document.background??> ${bgColor(item.document.background)}</#if>">
                        <div class="container">
                            <div class="row">
                                <div class="col-12<#if source != 'accordionItem'> col-lg-8</#if>">
                                    <@documentDownload document=item.document wide="true" />
                                </div>
                            </div>
                        </div>
                    </div>
                <#elseif item.type == 'bloat:externalLinks'>
                    <#if source != "accordionItem">
                        <@documentExternalLinks document=item.document wrapperClass="background-auto" />
                    </#if>
                <#elseif item.type == 'bloat:EventsList'>
                    <@documentEventslist module=item/>
                <#elseif item.type == 'bloat:FundingList'>
                    <@documentFundingList module=item/>
                <#elseif item.type == 'bloat:galleryDocument'>
                    <@documentGallery document=item.document wrapperClass="background-auto" />
                <#elseif item.type == 'bloat:IndustryEventsList'>
                    <@documentIndustryEventslist module=item/>
                <#elseif item.type == 'bloat:introduction'>
                    <@documentIntroduction document=item.document />
                <#elseif item.type == 'bloat:keyBenefits'>
                    <@documentKeyBenefits document=item.document wrapperClass="background-auto" source=source />
                <#elseif item.type == 'bloat:keyStatistics'>
                    <@documentKeyStatistics document=item.document wrapperClass="background-auto" />
                <#elseif item.type == 'bloat:navigationGrid'>
                    <@documentNavigationGrid document=item.document wrapperClass="background-auto" />
                <#elseif item.type == 'bloat:newsletter'>
                    <#if source != "accordionItem">
                        <@documentNewsletter document=item.document wrapperClass="background-auto" />
                    </#if>
                <#elseif item.type == 'bloat:NewsList'>
                    <@documentNewslist module=item/>
                <#elseif item.type == 'bloat:splitBlock'>
                    <@documentSplitBlock document=item.document />
                <#elseif item.type == 'bloat:stepByStep'>
                    <@documentStepByStep document=item.document wrapperClass="background-auto" />
                <#elseif item.type == 'bloat:ContentForm'>
                    <@documentContentForm document=item.document/>
                <#elseif item.type == 'bloat:UGC'>
                    <@documentUgc document=item.document wrapperClass="background-auto" />
                <#elseif item.type == 'bloat:CardList'>
                    <@documentCardList document=item.document wrapperClass="background-auto" />
                </#if>

                <#if source == "standardArticle" && item.type != 'navigationCardCompound' && item.cmsCompound>
                    </div>
                </#if>
            </#list>
        <#if wrapper != 'no-wrapper'>
            </div>
        </#if>
    </#if>
</#macro>
