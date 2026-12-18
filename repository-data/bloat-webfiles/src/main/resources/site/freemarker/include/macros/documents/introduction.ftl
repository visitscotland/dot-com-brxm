<#macro documentIntroduction document>
    <div class="content-introduction py-lg" data-test="introduction" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <@editButton document/>
        <div class="container">
            <div class="row">
                <div class="col-12 _col-md-6 col-lg-8 order-lg-2">
                    <div class="content-introduction__images">
                        <#if document.image1??>
                            <#assign image1AltAtt = ""/>
                            <#if document.imageType!false>
                                <#assign image1AltAtt = document.image1.description/>
                            </#if>
                            <figure class="content-introduction__images__image-lg">
                                <img
                                    width="1280"
                                    height="853"
                                    class="lazyloaded"
                                    loading="lazy"
                                    alt="${image1AltAtt}"
                                    data-src="<@hst.link hippobean=document.image1.md/>"
                                    data-srcset="<@hst.link hippobean=document.image1.sm/> 360w, <@hst.link hippobean=document.image1.md/> 720w, <@hst.link hippobean=document.image1.lg/> 1280w"
                                    data-sizes="(max-width: 360px) 360px, (max-width: 720px) 720px, (max-width: 1280px) 1280px, (max-width: 1920px) 1920px, 3840px"
                                    sizes="(max-width: 360px) 360px, (max-width: 720px) 720px, (max-width: 1280px) 1280px"
                                    srcset="<@hst.link hippobean=document.image1.sm/> 360w, <@hst.link hippobean=document.image1.md/> 720w, <@hst.link hippobean=document.image1.lg/> 1280w"
                                    src="<@hst.link hippobean=document.image1.md/>"
                                />
                                <#if document.image1.credit?? && document.image1.credit?length gt 0>
                                    <figcaption class="content-introduction__images__image-lg__caption" data-test="introduction-image1">
                                        <#if document.image2??><span class="d-none d-lg-inline">${label("introduction", "imagecredit.top")?html} </span></#if>${document.image1.credit}
                                    </figcaption>
                                </#if>
                            </figure>
                        </#if>
                        <#if document.image2??>
                            <#assign image2AltAtt = ""/>
                            <#if document.imageType!false>
                                <#assign image2AltAtt = document.image2.description/>
                            </#if>
                            <figure class="content-introduction__images__image-sm">
                                <img
                                    width="720"
                                    height="480"
                                    src="<@hst.link hippobean=document.image2.md/>"
                                    alt="${image2AltAtt}"
                                    data-test="introduction-image2"
                                    loading="lazy"
                                />
                                <#if document.image2.credit?? && document.image2.credit?length gt 0>
                                    <figcaption class="content-introduction__images__image-sm__caption">
                                        <span class="d-none d-lg-inline">${label("introduction", "imagecredit.right")?html} </span>${document.image2.credit}
                                    </figcaption>
                                </#if>
                            </figure>
                        </#if>
                    </div>
                </div>
                <div class="col-12 _col-md-6 col-lg-4 content-introduction__text-container">
                    <div class="content-introduction__text">
                        <h2 class="content-introduction__heading mb-3" data-test="introduction-title">${document.title?html}</h2>
                        <h3 class="h4" data-test="introduction-subtitle">${document.subtitle?html}</h3>
                        <p data-test="introduction-content">
                            ${document.introduction?html}
                        </p>
                    </div>
                    <#if document.link??>
                        <a href="<@hst.link hippobean=document.link/>" class="button button--icon-right banner-cta__button<#if document.linkStyle?? && document.linkStyle == 'Secondary'> button--keyline</#if>" data-test="introduction-link" aria-label="${document.ariaLabel!}">
                            Read More
                            <i class="icon icon-arrow-right"></i>
                        </a>
                    </#if>
                </div>
            </div>
            <#assign introductionBody><@hst.html hippohtml=document.body/></#assign>
            <#if document.body?? && introductionBody?has_content>
                <div class="row">
                    <div class="col-12 col-lg-7 user-content">
                        <div class="content-introduction__body" data-test="introduction-body">
                            <@hst.html hippohtml=document.body/>
                        </div>
                    </div>
                </div>
            </#if>
        </div>
    </div>
</#macro>
