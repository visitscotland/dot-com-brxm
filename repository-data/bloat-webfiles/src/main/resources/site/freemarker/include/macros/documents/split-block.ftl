<#macro documentSplitBlock document>
    <#if document??>
       <div
            class="split-block<#if document.anchorLinkList?? && document.anchorLinkList?has_content && document.anchorLinkList?size == 0 && document.alignImage?? && document.alignImage == 'left'> split-block--reverse</#if><#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>"
            <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>
        >
            <@editButton document/>
            <div class="container py-lg" data-test="split-block">
                <div class="row">
                    <div class="col-12 col-lg-7 split-block__first-column user-content">
                    <#if document.title?? && document.title?has_content>
                        <h2 data-test="split-block-heading">${document.title?html}</h2>
                    </#if>
                        <div data-test="split-block-body">
                            <@hst.html hippohtml=document.body/>
                        </div>
                        <#if document.download??>
                            <@documentDownload document=document.download wide="true" headingSize="h3" />
                        </#if>
                        <#if document.ctaButton?? && document.ctaButton.ctaButtonText?length gt 0>
                            <@documentCtaButton button=document.ctaButton />
                        </#if>
                    </div>
                    <#if document.anchorLinkList?size gt 0>
                    <div class="col-12 col-lg-5 col-md-8">
                        <@componentAnchorLinkList linkList=document.anchorLinkList />
                    <#elseif document.image??>
                    <div class="col-12 col-lg-5">
                        <figure>
                            <img
                                width="534"
                                height="267"
                                alt="<#if document.image.description??>${document.image.description}</#if>"
                                class="lazyloaded split-block__image"
                                loading="lazy"
                                data-src="<@hst.link hippobean=document.image.md/>"
                                data-srcset="<@hst.link hippobean=document.image.sm/> 360w, <@hst.link hippobean=document.image.md/> 720w, <@hst.link hippobean=document.image.lg/> 1280w"
                                data-sizes="(max-width: 360px) 360px, (max-width: 720px) 720px, (max-width: 1280px) 1280px, (max-width: 1920px) 1920px, 3840px"
                                srcset="<@hst.link hippobean=document.image.sm/> 360w, <@hst.link hippobean=document.image.md/> 720w, <@hst.link hippobean=document.image.lg/> 1280w"
                                sizes="(max-width: 360px) 360px, (max-width: 720px) 720px, (max-width: 1280px) 1280px"
                                src="<@hst.link hippobean=document.image.md/>"
                            />
                            <#if document.showImageCaption?? && document.showImageCaption == true>
                            <div class="row mt-2">
                            <#if document.image.description?has_content>
                                <div class="col-12 col-md-6 text-muted font-size-xxs">
                                    ${document.image.description}
                                </div>
                            </#if>
                            <#if document.image.credit?has_content>
                                <@hst.setBundle basename="image"/>
                                <@fmt.message key="image.credit" var="credit"/>
                                <div class="col-12 col-md-6 text-md-right text-muted font-size-xxs" data-test="split-block-credit">
                                    ${credit} ${document.image.credit}
                                </div>
                            </#if>
                            </div>
                            </#if>
                        </figure>
                    </#if>
                    </div>
                </div>
            </div>
        </div>
    </#if>
</#macro>
