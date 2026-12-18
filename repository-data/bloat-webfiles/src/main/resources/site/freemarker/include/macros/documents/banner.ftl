<#macro documentBanner document>
    <#if document.image?has_content>
        <@hst.link var="bannerImage" hippobean=document.image.original />
        <@hst.link var="bannerImageSM" hippobean=document.image.sm/>
        <@hst.link var="bannerImageMD" hippobean=document.image.md/>
        <@hst.link var="bannerImageLG" hippobean=document.image.lg/>
        <@hst.link var="bannerImageXL" hippobean=document.image.xl/>
    </#if>

    <header <#if !document.image?has_content>class="banner banner--default"<#else/>class="banner lazyload" style="background-image: url(${bannerImageLG});" data-bgset="${bannerImageSM} 320w [(max-width: 360px)] | ${bannerImageMD} 720w [(max-width: 720px)] | ${bannerImageLG} 1280w [(max-width: 1280px)] | ${bannerImageXL}" data-sizes="auto"</#if> data-test="page-banner">
        <#--  Image and Text  -->
        <div class="banner__header">
            <div class="banner__header__text">
                <div class="container">
                    <#if document.subheading?has_content>
                        <span class="banner__header__text__subtitle" data-test="page-banner-subtitle">${document.subheading}</span>
                    </#if>
                    <#if document.title?has_content>
                        <h1 class="banner__header__text__title" data-test="page-banner-title">${document.title}</h1>
                    </#if>
                    <div class="banner__header__text__buttons">
                        <#if document.buttonprimarytext?has_content && (document.buttonprimarylink?has_content || document.buttonprimarylinkexternal?has_content)>
                            <#if document.buttonprimarylink?has_content>
                                <#assign primarylink><@hst.link hippobean=document.buttonprimarylink/></#assign>
                            <#else>
                                <#assign primarylink>${document.buttonprimarylinkexternal}</#assign>
                            </#if>
                            <#assign primarylinktargetself = document.buttonprimarylink?has_content>
                            <a href="${primarylink}" class="button button--icon-right<#if document.buttonPrimaryStyle?? && document.buttonPrimaryStyle == 'Secondary'> button--keyline</#if>" data-test="banner-button-primary">
                                ${document.buttonprimarytext} <i class="icon icon-arrow-right"></i>
                            </a>
                        </#if>
                        <#if document.buttonsecondarytext?has_content && (document.buttonsecondarylink?has_content || document.buttonsecondarylinkexternal?has_content)>
                            <#if document.buttonsecondarylink?has_content>
                                <#assign secondarylink><@hst.link hippobean=document.buttonsecondarylink/></#assign>
                            <#else>
                                <#assign secondarylink>${document.buttonsecondarylinkexternal}</#assign>
                            </#if>
                            <#assign secondarylinktargetself = document.buttonsecondarylink?has_content>
                            <a href="${secondarylink}" class="button button--icon-right<#if !document.buttonSecondaryStyle?? || (document.buttonSecondaryStyle?? && document.buttonSecondaryStyle == 'Secondary')> button--keyline</#if>" data-test="banner-button-secondary">
                                ${document.buttonsecondarytext} <i class="icon icon-arrow-right"></i>
                            </a>
                        </#if>
                    </div>
                </div>
            </div>
        </div>

        <#--  Credit  -->
        <#if document.image?has_content>
            <#if document.image.description?has_content || document.image.credit?has_content>
                <div class="banner__credit">
                    <div class="banner__credit__details">
                        <div class="container py-2 pr-4 text-md-right">
                            <button class="banner__credit__details__button">
                                <span class="d-none d-lg-inline">${label('image','image.credit')} </span>
                                <i class="icon icon-picture ml-lg-1"></i>
                                <i class="icon icon-cross ml-lg-1"></i>
                            </button>
                            <#if document.image.description?has_content>
                                <div class="d-md-inline-block font-size-xxs" data-test="page-banner-description">${document.image.description} </div>
                            </#if>
                            <#if document.image.credit?has_content>
                                <div class="d-md-inline-block pl-md-3 font-size-xxs" data-test="page-banner-credit">${label('image','image.credit')}: ${document.image.credit}</div>
                            </#if>
                        </div>
                    </div>
                </div>
            </#if>
        </#if>
    </header>
</#macro>
