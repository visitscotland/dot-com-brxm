<#macro pageRelatedDocuments relatedDocuments="">
    <@hst.setBundle basename="essentials.global"/>
    <#if relatedDocuments?has_content>
    <div class="background-tartan py-lg">
        <div class="container" data-test="page-related-documents">
            <h2 class="h1 mb-4"><@fmt.message key="section.relatedlinks"/></h2>
            <div class="cards cards--x4">
                <#list relatedDocuments as item>
                    <#if item.image??>
                        <@hst.link var="cardImage" hippobean=item.image.md/>
                    </#if>
                    <#assign uniqueNo = item?split("@")[1] />
                    <article class="card card--related-documents has-edit-button" data-test="component-card" aria-label="${item.title} ${uniqueNo}">
                        <div class="card__link js-clickProxy">
                            <div class="card__link__image" data-test="component-card-image">
                                <div class="card__link__image__background lazyload" <#if item.image??>data-bg="${cardImage}"</#if>></div>
                                <div class="card__link__image__overlay"></div>
                            </div>
                            <div class="card__link__content">
                                <#if item.date?? && item.date.time??>
                                    <div data-test="component-card-date">
                                        <@fmt.formatDate value=item.date.time pattern="dd/MM/yyyy"/>
                                    </div>
                                </#if>
                                <#if item.title??>
                                    <h3 class="card__link__content__title" data-test="component-card-title">
                                        <a href="<@hst.link hippobean=item/>">
                                            ${limitText(item.title, 90)}
                                        </a>
                                    </h3>
                                </#if>
                            </div>
                            <#if item.summary??>
                                <div class="card__link__footer" data-test="component-card-summary">
                                    ${limitText(item.summary, 150)}
                                </div>
                            </#if>
                        </div>
                    </article>

                </#list>
            </div>
        </div>
    </div>
    </#if>
</#macro>
