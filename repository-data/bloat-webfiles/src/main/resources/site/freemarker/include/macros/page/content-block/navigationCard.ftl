<#macro compoundNavigationCard item>
    <#assign cardSummary = '' />
    <#if item.article.JCRType == 'bloat:eventsdocument'>
        <#assign cardSummary = item.article.shortdescription />
    <#else>
        <#assign cardSummary = item.article.summary />
    </#if>

    <div class="card card--navigation-grid card--${item.cardsize}">
        <div class="card__link js-clickProxy">
            <#if item.cardsize == "full-width" || item.cardsize == "one-half" || item.cardsize == "two-thirds">
                <div class="card__image">

                    <#if item.cardsize == "full-width">
                        <div class="card__image__background card__image--desktop d-none d-md-block lazyload" <#if item.article.image??>data-bg="<@hst.link hippobean=item.article.image.navigationCardLarge />"</#if>></div>
                        <div class="card__image__background card__image--mobile d-md-none lazyload" <#if item.article.image??>data-bg="<@hst.link hippobean=item.article.image.navigationCardLandscape />"</#if>></div>
                    <#elseif item.cardsize == "two-thirds">
                        <div class="card__image__background card__image--desktop d-none d-lg-block lazyload" <#if item.article.image??>data-bg="<@hst.link hippobean=item.article.image.navigationCardLarge />"</#if>></div>
                        <div class="card__image__background card__image--desktop d-none d-md-block lazyload" <#if item.article.image??>data-bg="<@hst.link hippobean=item.article.image.navigationCardPortrait />"</#if>></div>
                        <div class="card__image__background card__image--mobile d-md-none lazyload" <#if item.article.image??>data-bg="<@hst.link hippobean=item.article.image.navigationCardLandscape />"</#if>></div>
                    <#else>
                        <div class="card__image__background card__image--desktop d-none d-lg-block lazyload" <#if item.article.image??>data-bg="<@hst.link hippobean=item.article.image.navigationCardPortrait />"</#if>></div>
                        <div class="card__image__background card__image--mobile d-lg-none lazyload" <#if item.article.image??>data-bg="<@hst.link hippobean=item.article.image.navigationCardLandscape />"</#if>></div>
                    </#if>
                    <div class="card__image__overlay"></div>
                </div>
            </#if>
            <div class="card__content">
                <h3 class="card__content__title">
                    <a href="<@hst.link hippobean=item.article />">
                        ${limitText(item.article.title, 90)}
                    </a>
                </h3>
                <p class="card__content__summary">${cardSummary}</p>
                <#if item.articleReadTime?? && item.article.JCRType == "bloat:standardarticle" && item.articleReadTime gt 0>
                    <#-- TODO: Hard-coded text. Convert to label-->
                    <div class="card__content__read-time text-muted">${item.articleReadTime} min read</div>
                </#if>
                <#-- TODO: Hard-coded text. Convert to label-->
                <p class="card__content__link-text">Read More<i class="icon icon-chevron-right"></i></p>
            </div>
        </div>
    </div>
</#macro>
