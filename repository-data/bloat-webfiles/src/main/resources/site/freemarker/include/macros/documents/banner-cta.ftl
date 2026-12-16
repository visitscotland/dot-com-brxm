<#macro documentBannerCTA document>

    <@hst.setBundle basename="image"/>

    <div>
        <@editButton document/>
        <section class="banner-cta <#if document.theme?has_content>banner-cta--${document.theme}<#else>background-auto</#if> banner-cta--image-${document.alignimage?has_content?then(document.alignimage, 'left')}" data-test="banner-cta" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>

            <#if document.image?has_content>
                <@hst.link var="bannerCtaImageSM" hippobean=document.image.sm />
                <@hst.link var="bannerCtaImageMD" hippobean=document.image.md />

                <#assign imageAltAtt = ""/>
                <#if document.imageType == true>
                    <#assign imageAltAtt = document.image.description/>
                </#if>

                <div class="banner-cta__image">
                    <img width="360" height="240" alt="${imageAltAtt}" class="lazyload" loading="lazy" data-src="${bannerCtaImageSM}" data-srcset="${bannerCtaImageSM} 1x, ${bannerCtaImageMD} 2x" src="${bannerCtaImageMD}"/>
                </div>
            </#if>

            <div class="banner-cta__text">
                <#if document.title?has_content>
                    <h3 class="banner-cta__title" data-test="banner-cta-title">${document.title}</h3>
                </#if>
                <#if document.subheading?has_content>
                    <h4 class="banner-cta__subheading" data-test="banner-cta-subheading">${document.subheading}</h4>
                </#if>
                <#if document.content?has_content>
                    <div class="banner-cta__content" data-test="banner-cta-content"><@hst.html hippohtml=document.content /></div>
                </#if>

                <#if document.buttonprimarytext?has_content && (document.buttonprimarylink?has_content || document.buttonprimarylinkexternal?has_content)>
                    <#if document.buttonprimarylink?has_content>
                        <#assign primarylink><@hst.link hippobean=document.buttonprimarylink/></#assign>
                    <#else>
                        <#assign primarylink>${document.buttonprimarylinkexternal}</#assign>
                    </#if>
                    <#assign primarylinktargetself = document.buttonprimarylink?has_content>
                    <a href="${primarylink}" class="button button--icon-right banner-cta__button<#if document.buttonPrimaryStyle?? && document.buttonPrimaryStyle == 'Secondary'> button--keyline</#if>" data-test="banner-cta-button-primary" aria-label="${document.buttonPrimaryAriaLabel}">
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
                    <a href="${secondarylink}" class="button button--icon-right banner-cta__button<#if !document.buttonSecondaryStyle?? || (document.buttonSecondaryStyle?? && document.buttonSecondaryStyle == 'Secondary')> button--keyline</#if>" data-test="banner-cta-button-secondary"  aria-label="${document.buttonSecondaryAriaLabel}">
                        ${document.buttonsecondarytext} <i class="icon icon-arrow-right"></i>
                    </a>
                </#if>
            </div>
        </section>
    </div>

</#macro>
