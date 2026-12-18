<#macro documentCtaButton button>
    <#if button.ctaButtonInternalLink?has_content>
        <#assign link><@hst.link hippobean=button.ctaButtonInternalLink/></#assign>
    <#else>
        <#assign link>${button.ctaButtonExternalLink}</#assign>
    </#if>

    <a href="${link}" class="button <#if button.ctaButtonStyle?? && button.ctaButtonStyle == 'Secondary'>button--keyline</#if> button--icon-right mb-4 mt-2" <#if button.ctaButtonAriaLabel?has_content>aria-label='${button.ctaButtonAriaLabel}'</#if>  <#if button.ctaButtonStyle?? && button.ctaButtonStyle == 'Secondary'>data-test='cta-button-secondary'<#else>data-test='cta-button-primary'</#if>>${button.ctaButtonText}<i class="icon icon-arrow-right"></i>
    </a>

</#macro>
