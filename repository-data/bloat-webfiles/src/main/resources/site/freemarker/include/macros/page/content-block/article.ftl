<#macro compoundArticle item source>
    <div class="container" data-test="content-block-article">
        <div class="row">
            <div class="col-12<#if (!item.secondColumn?? || !item.secondColumn.body?has_content) && source == 'standardArticle'> col-lg-7</#if>">
                <div class="content-article">
                    <div class="user-content content-article__layout" data-test="content-block-article-body">
                        <div class="content-article__content-column">
                            <#if item.heading?has_content>
                                <h2 data-test="content-block-article-heading">
                                    ${item.heading}
                                </h2>
                            </#if>
                            <@hst.html hippohtml=item.body/>
                            <#if item.ctaButton?? && item.ctaButton.ctaButtonText?length gt 0>
                                <@documentCtaButton button=item.ctaButton />
                            </#if>
                        </div>

                        <#if item.secondColumn??>
                            <div class="content-article__content-column">
                                <@hst.html hippohtml=item.secondColumn.body />
                                <#if item.secondColumn.ctaButton?? && item.secondColumn.ctaButton.ctaButtonText?length gt 0>
                                    <@documentCtaButton button=item.secondColumn.ctaButton />
                                </#if>
                            </div>
                        </#if>
                    </div>
                </div>
            </div>
        </div>
    </div>
</#macro>
