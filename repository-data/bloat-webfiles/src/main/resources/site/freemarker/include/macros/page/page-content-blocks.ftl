<#macro pageContentBlocks blocks wrapper source="standardArticle">
    <#if blocks??>
        <#if wrapper != 'no-wrapper'>
            <div class="background-auto-wrapper">
        </#if>
            <#list blocks as block>
                <#if source == "standardArticle" && block.type != 'navigationCardCompound' && block.type != 'include'>
                    <div class="background-auto<#if block.background?? && block.background != 'auto'> ${bgColor(block.background)}</#if> py-lg" <#if block.anchorId?has_content>id="${formatAsId(block.anchorId)}"</#if>>
                </#if>
                <#if block.type == 'article'>
                    <div class="container" data-test="content-block-article">
                        <div class="row">
                            <div class="col-12<#if (!block.secondColumn?? || !block.secondColumn.body?has_content) && source == 'standardArticle'> col-lg-7</#if>">
                                <div class="content-article">
                                    <div class="user-content content-article__layout" data-test="content-block-article-body">
                                        <div class="content-article__content-column">
                                            <#if block.heading?has_content>
                                                <h2 data-test="content-block-article-heading">
                                                    ${block.heading}
                                                </h2>
                                            </#if>
                                            <@hst.html hippohtml=block.body/>
                                            <#if block.ctaButton?? && block.ctaButton.ctaButtonText?length gt 0>
                                                <@documentCtaButton button=block.ctaButton />
                                            </#if>
                                        </div>

                                        <#if block.secondColumn??>
                                        <div class="content-article__content-column">
                                            <@hst.html hippohtml=block.secondColumn.body />
                                            <#if block.secondColumn.ctaButton?? && block.secondColumn.ctaButton.ctaButtonText?length gt 0>
                                                <@documentCtaButton button=block.secondColumn.ctaButton />
                                            </#if>
                                        </div>
                                        </#if>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                <#elseif block.type == 'image'>

                    <@hst.setBundle basename="image"/>
                    <@hst.link var="img" hippobean=block.imagelink.original/>
                    <@hst.link var="imgSM" hippobean=block.imagelink.sm/>
                    <@hst.link var="imgMD" hippobean=block.imagelink.md/>
                    <@hst.link var="imgLG" hippobean=block.imagelink.lg/>
                    <@hst.link var="imgXL" hippobean=block.imagelink.xl/>
                    <div class="container" data-test="content-block-image">
                        <div class="row">
                            <div class="col-12 col-lg-7">
                                <figure>
                                    <img
                                        width="1920"
                                        height="1280"
                                        alt="${block.imagelink.description}"
                                        class="lazyload w-100"
                                        loading="lazy"
                                        src="data:image/gif;base64,R0lGODlhAQABAAAAACH5BAEKAAEALAAAAAABAAEAAAICTAEAOw=="
                                        data-src="${imgLG}"
                                        data-srcset="${imgSM} 320w,
                                                    ${imgMD} 720w,
                                                    ${imgLG} 1280w,
                                                    ${imgXL} 1920w"
                                    />
                                    <div class="row mt-2">
                                        <#if block.imagelink.description?has_content>
                                            <div class="col-12 col-md-6 text-muted font-size-xxs" data-test="content-block-description">${block.imagelink.description}</div>
                                        </#if>
                                        <#if block.imagelink.credit?has_content>
                                            <@fmt.message key="image.credit" var="credit"/>
                                            <div class="col-12 col-md-6 text-md-right text-muted font-size-xxs" data-test="content-block-credit">${credit} ${block.imagelink.credit}</div>
                                        </#if>
                                    </div>
                                </figure>
                            </div>
                        </div>
                    </div>

                <#elseif block.type == 'include'>
                    <#if (block.document.JCRType)??>
                        <#switch block.document.JCRType>
                            <#case 'bloat:chart'>
                                <@documentChart block.document />
                                <#break>
                            <#case 'bloat:DevDocument'>
                                <@documentDev block.document />
                                <#break>
                            <#case 'bloat:download'>
                                <div class="my-collapse container">
                                    <div class="row">
                                        <div class="col-12<#if source != 'accordionItem'> col-lg-8</#if>">
                                            <@documentDownload document=block.document wide="true" />
                                        </div>
                                    </div>
                                </div>
                                <#break>
                            <#case 'bloat:galleryDocument'>
                                <@documentGallery document=block.document wrapperClass="background-auto" />
                                <#break>
                            <#case 'bloat:externalLinks'>
                                <#if source != "accordionItem">
                                    <@documentExternalLinks document=block.document wrapperClass="background-auto" />
                                </#if>
                                <#break>
                            <#case 'bloat:keyBenefits'>
                                <@documentKeyBenefits document=block.document wrapperClass="background-auto" source=source />
                                <#break>
                            <#case 'bloat:keyStatistics'>
                                <@documentKeyStatistics document=block.document wrapperClass="background-auto" />
                                <#break>
                            <#case 'bloat:stepByStep'>
                                <@documentStepByStep document=block.document wrapperClass="background-auto" />
                                <#break>
                            <#case 'bloat:contentList'>
                                <@documentContentList document=block.document wrapperClass="background-auto" />
                                <#break>
                            <#case 'bloat:newsletter'>
                                <#if source != "accordionItem">
                                    <@documentNewsletter document=block.document wrapperClass="background-auto" />
                                </#if>
                                <#break>
                            <#case 'bloat:bannerdocument'>
                                <@documentBannerCTA document=block.document />
                                <#break>
                            <#case 'bloat:accordionGroup'>
                                <#if source != "accordionItem">
                                    <@documentAccordionGroup document=block.document wrapperClass="background-auto" />
                                </#if>
                                <#break>
                            <#case 'bloat:accordionItem'>
                                <#if source != "accordionItem">
                                    <@documentAccordionItem document=block.document itemNumber=block?index source=source />
                                </#if>
                                <#break>
                            <#case 'bloat:navigationGrid'>
                                <@documentNavigationGrid document=block.document wrapperClass="background-auto" />
                                <#break>
                            <#case 'bloat:splitBlock'>
                                <@documentSplitBlock document=block.document />
                                <#break>
                            <#default>
                            <#case 'bloat:alertBanner'>
                                <@documentAlertBanner document=block.document />
                                <#break>
                            <#case 'bloat:introduction'>
                                <@documentIntroduction document=block.document />
                                <#break>
                            <#case 'bloat:ContactList'>
                                <#import "content-block/include/contact-list.ftl" as contactList>
                                <!-- TODO: This is the only component currently allowed -->

                                <@documentContactlist module=pageItems[0]/>
                                <#break>
                        </#switch>
                    </#if>

                <#elseif block.type == 'quote'>

                    <div class="container" data-test="content-block-quote">
                        <div class="row mb-4">
                            <div class="col-12<#if source != 'accordionItem'> col-lg-7</#if>">
                                <blockquote class="content-quote">
                                    <@autoP block.quote?html />
                                    <footer>
                                        <cite>
                                            ${block.cite}
                                        </cite>
                                    </footer>
                                </blockquote>
                            </div>
                        </div>
                    </div>

                <#elseif block.type == 'video'>

                    <@requireModule key="vs-video-player" script="true" style="true" />
                    <div class="container" data-test="content-block-video">
                        <div class="row">
                            <div class="col-12<#if source != 'accordionItem'> col-lg-7</#if>">
                                <div data-test="content-block-video">
                                    <h2 data-test="content-block-video-heading">${block.title}</h2>
                        <#if block.videoOrientation?? || block.videoOrientation?has_content>
                        <#if block.videoOrientation == "Portrait">
                                </div>
                            </div>
                        </div>
                        <div class="row justify-content-lg-center">
                            <div class="col-12 col-lg-7 col-xl-3">
                                <div data-test="document-video">
                        </#if>
                        </#if>
                                    <vs-video-player
                                        data-vue="vs-video-player"
                                        class="mt-3"
                                        url="${block.videoLink}"
                                        :lazyload="true"
                                        title="${block.title?replace('"', '&apos;')}"
                                        orientation="${(block.videoOrientation?has_content)?then(block.videoOrientation, 'Landscape')}"
                                    ></vs-video-player>
                                </div>
                            </div>
                        </div>
                    </div>

                <#elseif block.type == 'navigationCardCompound'>

                    <#if block.article??>
                        <#assign cardSummary = '' />
                        <#if block.article.JCRType == 'bloat:eventsdocument'>
                            <#assign cardSummary = block.article.shortdescription />
                        <#else>
                            <#assign cardSummary = block.article.summary />
                        </#if>
                        <div class="card card--navigation-grid card--${block.cardsize}">
                            <div class="card__link js-clickProxy">
                                <#if block.cardsize == "full-width" || block.cardsize == "one-half" || block.cardsize == "two-thirds">
                                    <div class="card__image">
                                        <#if block.cardsize == "full-width">
                                            <div class="card__image__background card__image--desktop d-none d-md-block lazyload" <#if block.article.image??>data-bg="<@hst.link hippobean=block.article.image.navigationCardLarge />"</#if>></div>
                                            <div class="card__image__background card__image--mobile d-md-none lazyload" <#if block.article.image??>data-bg="<@hst.link hippobean=block.article.image.navigationCardLandscape />"</#if>></div>
                                        <#elseif block.cardsize == "two-thirds">
                                            <div class="card__image__background card__image--desktop d-none d-lg-block lazyload" <#if block.article.image??>data-bg="<@hst.link hippobean=block.article.image.navigationCardLarge />"</#if>></div>
                                            <div class="card__image__background card__image--desktop d-none d-md-block lazyload" <#if block.article.image??>data-bg="<@hst.link hippobean=block.article.image.navigationCardPortrait />"</#if>></div>
                                            <div class="card__image__background card__image--mobile d-md-none lazyload" <#if block.article.image??>data-bg="<@hst.link hippobean=block.article.image.navigationCardLandscape />"</#if>></div>
                                        <#else>
                                            <div class="card__image__background card__image--desktop d-none d-lg-block lazyload" <#if block.article.image??>data-bg="<@hst.link hippobean=block.article.image.navigationCardPortrait />"</#if>></div>
                                            <div class="card__image__background card__image--mobile d-lg-none lazyload" <#if block.article.image??>data-bg="<@hst.link hippobean=block.article.image.navigationCardLandscape />"</#if>></div>
                                        </#if>
                                        <div class="card__image__overlay"></div>
                                    </div>
                                </#if>
                                <div class="card__content">
                                    <h3 class="card__content__title">
                                        <a href="<@hst.link hippobean=block.article />">
                                            ${limitText(block.article.title, 90)}
                                        </a>
                                    </h3>
                                    <p class="card__content__summary">${limitText(cardSummary, 180)}</p>
                                    <#if block.articleReadTime?? && block.articleReadTime?has_content && block.article.JCRType == "bloat:standardarticle" && block.articleReadTime gt 0>
                                        <div class="card__content__read-time">${block.articleReadTime} min read</div>
                                    </#if>
                                    <div class="card__content__link-text"><p>Read More</p><i class="icon icon-chevron-right"></i></div>
                                </div>
                            </div>
                        </div>
                    </#if>
                </#if>

                <#if source == "standardArticle" && block.type != 'navigationCardCompound' && block.type != 'include'>
                    </div>
                </#if>
            </#list>
        <#if wrapper != 'no-wrapper'>
            </div>
        </#if>
    </#if>
</#macro>
