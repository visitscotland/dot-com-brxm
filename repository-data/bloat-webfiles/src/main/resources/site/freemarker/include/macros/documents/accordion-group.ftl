<#macro documentAccordionGroup document source="standardArticle" wrapperClass="">
    <#if document??>
        <@requireModule key="vs-accordion" script="true" style="true" />
        <div class="${wrapperClass}<#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>"  <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
            <@editButton document/>
            <div class="container py-lg">
                <div class="row">
                    <div class="col-12 col-lg-7">
                        <#if document.title??>
                            <h2 data-test="accordion-group__heading">${document.title?html}</h2>
                        </#if>
                        <#if document.mainAccordionItems??>
                            <vs-accordion
                                :number-of-accordions="${document.mainAccordionItems?size}"
                                :labels='{
                                    closeAll:   "${label('accordions','close.all')?replace("'", "&apos;")}",
                                    openAll:    "${label('accordions','open.all')?replace("'", "&apos;")}",
                                }'
                            >
                                <#assign uniqueNo = document?split("@")[1] />
                                <@pageContentBlocks blocks = document.mainAccordionItems wrapper="no-wrapper" source=uniqueNo />
                            </vs-accordion>
                        </#if>
                    </div>
                </div>
            </div>
        </div>
    </#if>
</#macro>
