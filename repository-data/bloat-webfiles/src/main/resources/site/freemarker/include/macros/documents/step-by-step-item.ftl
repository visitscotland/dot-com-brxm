<#macro documentStepByStepItem stepByStepItems>
    <ol class="step-by-step__list">
        <#list stepByStepItems as item>
            <li class="step-by-step__list__item">
                <span class="step-by-step__list__item__number">${item?counter}</span>
                <#if item.stepTitle??>
                    <h4 class="step-by-step__list__item__heading">${item.stepTitle}</h4>
                </#if>
                <#if item.description??>
                    <@hst.html hippohtml=item.description/>
                </#if>
                <#if item.download??>
                    <div class="mb-5">
                        <@documentDownload document=item.download wide="true" />
                    </div>
                </#if>
                <#if item.ctaButtonCompound.ctaButtonText?length gt 0>
                    <@documentCtaButton button=item.ctaButtonCompound />
                </#if>
            </li>
        </#list>
    </ol>
</#macro>
