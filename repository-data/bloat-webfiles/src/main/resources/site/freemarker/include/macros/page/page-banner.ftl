<#macro pageBanner
    title=""
    subtitle=""
    image=""
    htmlWrapper="header"
    htmlTitle="h1"
>
<#if image?has_content>
    <@hst.link var="bannerImage" hippobean=image.original />
    <@hst.link var="bannerImageSM" hippobean=image.sm/>
    <@hst.link var="bannerImageMD" hippobean=image.md/>
    <@hst.link var="bannerImageLG" hippobean=image.lg/>
    <@hst.link var="bannerImageXL" hippobean=image.xl/>
</#if>
    <${htmlWrapper} <#if !image?has_content>class="banner banner--default"<#else/>class="banner lazyload" style="background-image: url(${bannerImageLG});" data-bgset="${bannerImageSM} 320w [(max-width: 360px)] | ${bannerImageMD} 720w [(max-width: 720px)] | ${bannerImageLG} 1280w [(max-width: 1280px)] | ${bannerImageXL}" data-sizes="auto"</#if> data-test="page-banner">

        <#--  Image and Text  -->
        <div class="banner__header">
            <div class="banner__header__text">
                <div class="container">
                    <#if subtitle?has_content>
                        <h6 class="banner__header__text__subtitle" data-test="page-banner-subtitle">${subtitle}</h6>
                    </#if>
                    <#if title?has_content>
                        <${htmlTitle} class="banner__header__text__title" data-test="page-banner-title">${title}</${htmlTitle}>
                    </#if>
                </div>
            </div>
        </div>

        <#--  Credit  -->
        <#if image?has_content>
            <#if image.description?has_content || image.credit?has_content>
                <div class="banner__credit">
                    <div class="banner__credit__details">
                        <div class="container py-2 pr-4 text-md-right">
                            <button class="banner__credit__details__button"><span class="d-none d-lg-inline">${label('image','image.credit')} </span><i class="icon icon-picture ml-lg-1"></i><i class="icon icon-cross ml-lg-1"></i></button>
                            <#if image.description?has_content>
                                <div class="d-md-inline-block font-size-xxs" data-test="page-banner-description">${image.description} </div>
                            </#if>
                            <#if image.credit?has_content>
                                <@fmt.message key="image.credit" var="credit"/>
                                <div class="d-md-inline-block pl-md-3 font-size-xxs" data-test="page-banner-credit">${label('image','image.credit')}: ${image.credit}</div>
                            </#if>
                        </div>
                    </div>
                </div>
            </#if>
        </#if>
    </${htmlWrapper}>
</#macro>
