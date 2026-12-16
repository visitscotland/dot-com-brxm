<#include "../../include/imports.ftl">
<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.BannerModalDocument" -->

<#if document??>
    <@requireModule key="vs-modal" script="true" style="true"/>
    <@hst.setBundle basename="image"/>

    <#if document.title?has_content>
            <section class="banner-cta <#if document.theme?has_content>banner-cta--${document.theme}<#else>background-auto</#if> banner-cta--image-${document.alignimage?has_content?then(document.alignimage, 'left')}" data-test="banner-cta">

            <#if document.image?has_content>
                <@hst.link var="bannerCtaImageSM" hippobean=document.image.sm />
                <@hst.link var="bannerCtaImageMD" hippobean=document.image.md />

                <div class="banner-cta__image">
                    <img width="360" height="240" alt="" class="lazyload" loading="lazy" data-src="${bannerCtaImageSM}" data-srcset="${bannerCtaImageSM} 1x, ${bannerCtaImageMD} 2x" src="${bannerCtaImageMD}"/>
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

                <#if document.modalContentBlock??>
                    <vs-modal
                        button-aria-label="${label("modal", "modal.newsletter.subscribe")?html}"
                        button-class="button button--icon-right banner-cta__button<#if document.buttonStyle?? && document.buttonStyle == 'Secondary'> button--keyline</#if>"
                        data-test="open-modal"
                        :button-only="true"
                        modal-type="newsletter"
                    >
                        <template slot="button-content">
                            ${label("modal", "modal.newsletter.subscribe")?html}
                            <i class="icon icon-arrow-right"></i>
                        </template>
                    </vs-modal>
                </#if>
            </div>
        </section>
    <#else>
        <vs-modal
            button-aria-label="${label("footer.signup", "footer.signup.text")?html}"
            button-class="button button--keyline-white"
            data-test="open-modal"
            modal-type="newsletter"
        >
            <template slot="button-content">
                ${label("footer.signup", "footer.signup.text")?html}
            </template>

            <template slot="modal-content">
                <@pageContentBlocks blocks = document.modalContentBlock wrapper="wrapper" />
            </template>

            <#if document.privacypolicyurl??>
                <template slot="modal-footer">
                    <div class="modal-footer text-center">
                        <a href="<@hst.link hippobean=document.privacypolicyurl />">${label("modal", "modal.privacy.link")?html}</a>
                    </div>
                </template>
            </#if>
        </vs-modal>
    </#if>
<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<#elseif editMode>
  <@editModeLabel title="Modal Banner Component" />
</#if>
