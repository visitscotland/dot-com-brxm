<#macro documentAlertBanner document>
    <#if document??>
        <@requireModule key="vs-alert" script="true" style="true" />

        <#if document.anchorId?has_content>
            <#assign anchorId = formatAsId(document.anchorId)>
        <#else>
            <#assign anchorId="">
        </#if>

        <#if document.buttonText?has_content>
            <#assign buttonText = document.buttonText>
        <#else>
            <#assign buttonText = "">
        </#if>

        <#if document.buttonLink?has_content>
            <#assign buttonLink = document.buttonLink>
        <#else>
            <#assign buttonLink ="">
        </#if>

        <#if document.externalLink?has_content>
            <#assign externalLink = document.externalLink>
        <#else>
            <#assign externalLink = "">
        </#if>

        <#if document.ariaLabel?has_content>
            <#assign ariaLabel = document.ariaLabel>
        <#else>
            <#assign ariaLabel="">
        </#if>

        <#if document.backgroundColor?has_content>
            <#assign backgroundColor = document.backgroundColor>
        <#else>
            <#assign backgroundColor="">
        </#if>

        <#if document.buttonLink?has_content && document.buttonText?has_content>
            <#assign includeButton="true">
        <#else>
            <#assign includeButton="false">
        </#if>

        <#if document.externalLink?has_content && document.buttonText?has_content>
            <#assign includeExternalLink="true">
        <#else>
            <#assign includeExternalLink="false">
        </#if>

        <#if document.siteWideBanner?has_content>
            <#assign siteWideBanner = document.siteWideBanner?c >
        <#else>
            <#assign siteWideBanner="false">
        </#if>

         <#if siteWideBanner == "false" && includeButton = "false">
            <#assign textColumnWidth = 10>
        <#elseif siteWideBanner == "false" && includeButton = "true" >
            <#assign textColumnWidth = 6>
         <#elseif siteWideBanner == "true" && includeExternalLink == "true">
             <#assign textColumnWidth = 8>
        <#elseif siteWideBanner == "true" && includeButton = "false" >
            <#assign textColumnWidth = 12>
        <#else>
            <#assign textColumnWidth = 8>
        </#if>

    <div
        class="alert-banner <#if siteWideBanner=='false'>alert-banner--icon</#if> alert-banner--${backgroundColor}"
        id="${anchorId}"
    >
        <div class="container alert-banner__content">
            <div class="row">
            <#if siteWideBanner=="false">
                <div class="col-md-2 p-0 alert-banner__icon"></div>
            </#if>
                <div class="col-md-${textColumnWidth} alert-banner__left-column">
                <p><@autoBr document.bannerText?html /></p>
                </div>
            <#if includeButton=="true">
                <div class="col-md-4 alert-banner__right-column">
                    <a
                        href="<@hst.link hippobean=document.buttonLink />"
                        class="button button--icon-right alert-banner__link"
                        data-test="alert-banner-button"
                        target="_self"
                        <#if ariaLabel?has_content>
                            aria-label="${ariaLabel}"
                        </#if>>
                      ${buttonText}<i class="icon icon-arrow-right"></i>
                    </a>
                </div>
            </#if>
            <#if includeExternalLink=="true">
                <div class="col-md-4 alert-banner__right-column">
                    <a
                        href="${document.externalLink}"
                        class="button button--icon-right alert-banner__link"
                        data-test="alert-banner-button"
                        target="_blank"
                        <#if ariaLabel?has_content>
                        aria-label="${ariaLabel}"
                        </#if>>
                        ${buttonText}<i class="icon icon-arrow-right"></i>
                    </a>
                </div>
            </#if>
            </div>
        </div>
    </div>
        </div>
    </#if>
</#macro>
