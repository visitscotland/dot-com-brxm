<#macro componentSearch includeResults="false" title="null">
    <div class="search" data-test="search">
        <div id="cludo-global-search">
            <div id="cludo-search-results" class="cludo-search-results">
                <div class="search__header cludo-hero-header">
                    <form role="search" class="search__header__form">
                        <div class="container">
                            <div class="row justify-content-center">
                                <div class="col-12 col-lg-8">
                                    <h1 class="search__header__label" for="siteHeaderSearch" data-test="search-title">
                                        <#if title == "null">
                                            ${label("essentials.searchbox", "searchbox.label")?html}
                                        <#else>
                                            ${title}
                                        </#if>
                                    </h1>
                                    <div class="search__header__input-box cludo-input-form" role="search" autocomplete="off" id="cludo-search-input">
                                        <input type="text" class="search__header__input-box__input" id="siteHeaderSearch" data-test="search-input" autocomplete="off" name="query" placeholder="${label("essentials.searchbox", "searchbox.placeholder")?html}" required>
                                        <button type="submit" class="btn btn-primary search__header__input-box__button" data-test="search-button"><span class="sr-only">${label("essentials.searchbox", "searchbox.submitbutton")?html}</span><i class="icon icon-search"></i></button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                    <svg class="d-none d-lg-block search__header__logo" width="100" height="100" viewbox="0 0 70 100">
                        <use xlink:href="#svg-vs-thistle"></use>
                    </svg>
                </div>
                <div class="cludo-search-results__layout">
                    <noscript>Javascript is turned off. Allow Javascript in your browser in order to do a search.</noscript>
                    <div class="cludo-search-results__facets search-filters" aria-controls="search-results">
                    </div>
                    <div class="cludo-search-results__search-result-count search-result-count" role="status">
                    </div>
                    <div class="cludo-search-results__did-you-mean search-did-you-mean" role="complementary">
                    </div>
                    <div class="cludo-search-results__results search-results" role="region" id="search-results" aria-live="polite" aria-label="Search results"></div>
                    <div class="row justify-content-center">
                        <div class="col-12 col-lg-8"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</#macro>
