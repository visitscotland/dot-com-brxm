<#macro documentStepByStep document wrapperClass>
    <div class="<#if wrapperClass?has_content>${wrapperClass}</#if><#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <@editButton document/>
        <div class="container py-lg">
            <div class="row">
                <#if document.title?? & document.title?length gt 0>
                    <h2 class="col-12 col-lg-8 pb-3 pb-lg-5" data-test="step-by-step__heading">${document.title?html}</h2>
                </#if>
            </div>
            <div class="row">
                <div class="col-12<#if document.secondarySequence?size gt 0> col-lg-6 <#else> col-lg-8</#if>">
                    <div class="step-by-step<#if document.secondarySequence?size gt 0> mx-lg-4 mb-4</#if>">
                        <article class="has-edit-button" data-test="step-by-step">
                            <#if document.primarySequence??>
                                <#if document.primarySequenceTitle??>
                                    <h3>${document.primarySequenceTitle?html}</h3>
                                </#if>
                                <#if document.primarySequenceIntroduction??>
                                    <p class="mb-5">${document.primarySequenceIntroduction?html}</p>
                                </#if>
                                <ol class="step-by-step__list user-content">
                                    <#list document.primarySequence as item>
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
                                                    <#if document.secondarySequence?size gt 0>
                                                        <@documentDownload document=item.download wide="false" headingSize="h5" />
                                                    <#else>
                                                        <@documentDownload document=item.download wide="true" headingSize="h5" />
                                                    </#if>
                                                </div>
                                            <#elseif item.ctaButtonCompound?has_content && item.ctaButtonCompound.ctaButtonText?length gt 0>
                                                <@documentCtaButton button=item.ctaButtonCompound />
                                            <#else>
                                                <#list item.mediaBlock as block>
                                                    <#if block.type == 'image'>
                                                        <@hst.setBundle basename="image"/>
                                                        <@hst.link var="img" hippobean=block.imagelink.original/>
                                                        <@hst.link var="imgSM" hippobean=block.imagelink.sm/>
                                                        <@hst.link var="imgMD" hippobean=block.imagelink.md/>
                                                        <@hst.link var="imgLG" hippobean=block.imagelink.lg/>
                                                        <@hst.link var="imgXL" hippobean=block.imagelink.xl/>

                                                        <img
                                                            width="1920"
                                                            height="1280"
                                                            alt="${block.imagelink.description}"
                                                            class="lazyload w-100 mb-3"
                                                            loading="lazy"
                                                            src="data:image/gif;base64,R0lGODlhAQABAAAAACH5BAEKAAEALAAAAAABAAEAAAICTAEAOw=="
                                                            data-src="${imgLG}"
                                                            data-srcset="${imgSM} 320w,
                                                                        ${imgMD} 720w,
                                                                        ${imgLG} 1280w,
                                                                        ${imgXL} 1920w"
                                                        />
                                                    <#elseif block.type == 'video'>
                                                        <@requireModule key="vs-video-player" script="true" style="true" />
                                                        <#if block.videoOrientation == "Portrait">
                                                        <div class="row justify-content-center">
                                                                <div data-test="document-video">
                                                        </#if>
                                                                    <vs-video-player
                                                                        data-vue="vs-video-player"
                                                                        class="mt-3 mb-3"
                                                                        url="${block.videoLink}"
                                                                        :lazyload="true"
                                                                        title="${block.title?replace('"', '&apos;')}"
                                                                        orientation="${block.videoOrientation}"
                                                                    ></vs-video-player>
                                                        <#if block.videoOrientation == "Portrait">
                                                                </div>
                                                        </div>
                                                        </#if>
                                                    </#if>
                                                </#list>
                                            </#if>
                                        </li>
                                    </#list>
                                </ol>
                            </#if>
                        </article>
                    </div>
                </div>
            <#if document.secondarySequence?size gt 0>
                <div class="col-12 col-lg-6">
                    <div class="step-by-step<#if document.secondarySequenceLanguage?? && document.secondarySequenceLanguage == 'gaelic'> step-by-step--gaelic</#if>">
                        <article data-test="step-by-step">
                            <#if document.secondarySequenceTitle??>
                                <h3>${document.secondarySequenceTitle?html}</h3>
                            </#if>
                            <#if document.secondarySequenceIntroduction??>
                                <p class="mb-5">${document.secondarySequenceIntroduction?html}</p>
                            </#if>
                            <#if document.secondarySequence??>
                                <ol class="step-by-step__list user-content">
                                    <#list document.secondarySequence as secondaryItem>
                                        <li class="step-by-step__list__item">
                                            <span class="step-by-step__list__item__number">${secondaryItem?counter}</span>
                                            <#if secondaryItem.stepTitle??>
                                                <h4 class="step-by-step__list__item__heading">${secondaryItem.stepTitle}</h4>
                                            </#if>
                                            <#if secondaryItem.description??>
                                                <@hst.html hippohtml=secondaryItem.description/>
                                            </#if>
                                            <#if secondaryItem.download??>
                                                <div class="mb-5">
                                                    <@documentDownload document=secondaryItem.download wide="false" />
                                                </div>
                                            <#elseif secondaryItem.ctaButtonCompound?? && secondaryItem.ctaButtonCompound.ctaButtonText?length gt 0>
                                                <@documentCtaButton button=secondaryItem.ctaButtonCompound />
                                            <#else>
                                                <#list secondaryItem.mediaBlock as block>
                                                    <#if block.type == 'image'>
                                                        <@hst.setBundle basename="image"/>
                                                        <@hst.link var="img" hippobean=block.imagelink.original/>
                                                        <@hst.link var="imgSM" hippobean=block.imagelink.sm/>
                                                        <@hst.link var="imgMD" hippobean=block.imagelink.md/>
                                                        <@hst.link var="imgLG" hippobean=block.imagelink.lg/>
                                                        <@hst.link var="imgXL" hippobean=block.imagelink.xl/>

                                                        <img
                                                            width="1920"
                                                            height="1280"
                                                            alt="${block.imagelink.description}"
                                                            class="lazyload w-100 mb-3"
                                                            loading="lazy"
                                                            src="data:image/gif;base64,R0lGODlhAQABAAAAACH5BAEKAAEALAAAAAABAAEAAAICTAEAOw=="
                                                            data-src="${imgLG}"
                                                            data-srcset="${imgSM} 320w,
                                                                        ${imgMD} 720w,
                                                                        ${imgLG} 1280w,
                                                                        ${imgXL} 1920w"
                                                        />
                                                    <#elseif block.type == 'video'>
                                                        <@requireModule key="vs-video-player" script="true" style="true" />
                                                        <#if block.videoOrientation == "Portrait">
                                                        <div class="row justify-content-lg-center">
                                                            <div class="col-12 col-lg-8 col-xl-3">
                                                                <div data-test="document-video">
                                                        </#if>
                                                                    <vs-video-player
                                                                        data-vue="vs-video-player"
                                                                        class="mt-3 mb-3"
                                                                        url="${block.videoLink}"
                                                                        :lazyload="true"
                                                                        title="${block.title?replace('"', '&apos;')}"
                                                                        orientation="${block.videoOrientation}"
                                                                    ></vs-video-player>
                                                        <#if block.videoOrientation == "Portrait">
                                                                </div>
                                                            </div>
                                                        </div>
                                                        </#if>
                                                    </#if>
                                                </#list>
                                            </#if>
                                        </li>
                                    </#list>
                                </ol>
                            </#if>
                        </article>
                    </div>
                </div>
            </#if>
            </div>
        </div>
    </div>
</#macro>
