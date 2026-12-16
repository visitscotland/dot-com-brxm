<#macro documentBannerSplitblock document>
    <#if document.image?has_content>
        <@hst.link var="bannerImage" hippobean=document.image.original />
        <@hst.link var="bannerImageSM" hippobean=document.image.sm/>
        <@hst.link var="bannerImageMD" hippobean=document.image.md/>
        <@hst.link var="bannerImageLG" hippobean=document.image.lg/>
        <@hst.link var="bannerImageXL" hippobean=document.image.xl/>
    </#if>

    <section class="banner-splitblock">
        <@editButton document/>

        <div class="banner-splitblock__grid">
            <div <#if !document.image?has_content>class="banner-splitblock__image banner--default"<#else/>class="banner banner-splitblock__image lazyload banner-splitblock__header" style="background-image: url(${bannerImageLG});" data-bgset="${bannerImageSM} 320w [(max-width: 360px)] | ${bannerImageMD} 720w [(max-width: 720px)] | ${bannerImageLG} 1280w [(max-width: 1280px)] | ${bannerImageXL}" data-sizes="auto"</#if> data-test="page-banner">
            </div>
            <div class="banner-splitblock__gradient"></div>
            <div class="banner-splitblock__container">
                <div class="banner-splitblock__text">
                        <h1
                            class="banner-splitblock__text-title"
                            data-test="page-banner-title"
                        >
                        <#if document.prefix?has_content>
                            <span class="banner-splitblock__text-prefix">
                                ${document.prefix}
                            </span>
                        </#if>
                        <#if document.title?has_content>
                            ${document.title}
                        <#else>
                            VisitScotland's Corporate Website
                        </#if>
                        </h1>
                    <#if document.content?has_content>
                        <div
                            class="banner-splitblock__content"
                            data-test="page-banner-content"
                        >
                            <@hst.html hippohtml=document.content/>
                        </div>
                    </#if>
                </div>
            </div>
        </div>
    </section>
</#macro>
