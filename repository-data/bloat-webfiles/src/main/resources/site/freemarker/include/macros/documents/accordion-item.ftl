<#macro documentAccordionItem document itemNumber source="">
    <#if document?? && itemNumber??>
        <vs-accordion-item
            id="accordion-${source}-${itemNumber}"
            ref="accordionItem-${itemNumber}"
        >
            <template slot="title">${limitText(document.heading, 190)}</template>
            <template slot="body">
                <@pageContentBlocks blocks = document.mainAccordionBlocks wrapper="no-wrapper" source="accordionItem" />
                <#if document.ctaButtonCompound?? && document.ctaButtonCompound.ctaButtonText?has_content>
                    <@documentCtaButton button=document.ctaButtonCompound />
                </#if>
            </template>
        </vs-accordion-item>
    </#if>
</#macro>
