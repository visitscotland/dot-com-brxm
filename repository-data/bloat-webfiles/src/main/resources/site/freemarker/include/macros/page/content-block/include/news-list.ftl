<#macro documentNewslist module>
    <@requireModule key="vs-list" script="true" style="true" />
    <#assign cludoFilter = (module.filter)!"">
    <@hst.link var="currentPageUrl"/>

    <@editButton module.document/>
    <div class="background-auto py-lg<#if module.document.background?? && module.document.background != 'auto'> ${bgColor(module.document.background)}</#if>">
        <div id="cludo-news-search">
            <div id="cludo-search-results" class="cludo-search-results">
                <div class="cludo-search-results__layout">
                    <h2 slot="list-heading" class="news-heading">
                        <#if module.title?has_content>
                            ${module.title?html}
                        <#else>
                            ${label('essentials.news', 'news.componenttitle')}
                        </#if>
                    </h2>
                    <#-- TODO: Hard-coded text. Convert to label-->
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
</#macro>
