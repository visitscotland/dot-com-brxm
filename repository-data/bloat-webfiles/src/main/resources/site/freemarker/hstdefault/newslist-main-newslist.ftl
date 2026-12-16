<#include "../include/imports.ftl">
<#-- @ftlvariable name="pageable" type="org.onehippo.cms7.essentials.components.paging.Pageable" -->
<#-- @ftlvariable name="cparam" type="com.visitscotland.hippo.org.components.NewsFilterListComponentInfo" -->
<#-- @ftlvariable name="param" type="com.visitscotland.hippo.org.components.NewsListComponentInfo" -->

<#if pageable??>
    <@requireModule key="vs-list" script="true" style="true" />
    <#assign cludoFilter = "">

    <#assign isESNewsComponent = false>
    <#if cparam.eventScotlandNews>
        <#assign isESNewsComponent = true>
        <#assign cludoFilter = "EventScotland news">
    </#if>

    <#assign isCVNewsComponent = false>
    <#if cparam.coronavirusNews>
        <#assign isCVNewsComponent = true>
        <#assign cludoFilter = "Coronavirus (COVID-19)">
    </#if>

    <#assign isResponsibleTourismNewsComponent = false>
    <#if cparam.responsibleTourismNews>
        <#assign isResponsibleTourismNewsComponent = true>
        <#assign cludoFilter = "Responsible Tourism">
    </#if>

    <#assign isResearchInsightsNewsComponent = false>
    <#if cparam.researchInsightsNews>
        <#assign isResearchInsightsNewsComponent = true>
        <#assign cludoFilter = "Research and insights">
    </#if>

    <#--  Get the current page URL, this is used for the cludo news search  -->
    <@hst.link var="currentPageUrl"/>

    <div class="background-auto py-lg">
        <div id="cludo-news-search">
            <div id="cludo-search-results" class="cludo-search-results">
                <div class="cludo-search-results__layout">
                    <h2 slot="list-heading" class="news-heading">
                            <#if isESNewsComponent>
                                ${label('essentials.news', 'news.escomponenttitle')}
                            <#elseif isResearchInsightsNewsComponent>
                                ${label('essentials.news', 'news.researchinsightscomponenttitle')}
                            <#elseif isCVNewsComponent>
                                ${label('essentials.news', 'news.cvcomponenttitle')}
                            <#else>
                                ${label('essentials.news', 'news.componenttitle')}
                            </#if>
                        </h2>
                        <noscript>Javascript is turned off. Allow Javascript in your browser in order to do a search.</noscript>
                        <div class="cludo-search-results__dropdowns-search">
                            <div class="cludo-search-results__facets search-filters" aria-controls="search-results"></div>
                            <div class="cludo-search-results__search-result-count search-result-count" role="status"></div>
                            <div class="cludo-input-form-news" role="search" autocomplete="off" id="cludo-search-input-news">
                                <div class="cludo-input-form-news__text-button">
                                    <input type="text" class="cludo-search-input-news-text" name="query" autocomplete="off" placeholder="Search by keyword..." required="">
                                    <button type="submit" class="btn btn-primary cludo-search-input-news-button" data-test="search-button"><span class="sr-only">Search news</span><i class="icon icon-search"></i></button>
                                </div>
                            </div>
                        </div>
                        <div class="cludo-search-results__did-you-mean search-did-you-mean" role="complementary"></div>
                        <div class="cludo-search-results__results search-results" role="region" id="search-results"></div>
                    </div>
                </div>
            </div>
        </div>
        <script>
            var cludo_filter = '${cludoFilter}'; // Inside '' add the category that should be used for filtering. This is based on categories
            var cludo_engineIdNews = 13182; //Engine ID News
            var cludo_searchUrlNews = '${currentPageUrl}'; //Search URL - change this to reflect the actual search URL
        </script>
<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<#elseif editMode>
    <@editModeLabel title="News List Component" />
</#if>
