<#macro documentKeyStatistics document wrapperClass>
    <div class="<#if wrapperClass?has_content>${wrapperClass}</#if><#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <@editButton document/>

        <article class="has-edit-button" data-test="key-statistics">
            <div class="key-statistics">
                <div class="container py-lg">
                    <div class="row">
                        <div class="col-12">
                            <#if document.title??>
                                <h2 class="my-4" data-test="key-statistics-heading">${document.title?html}</h2>
                            </#if>
                        </div>
                    </div>
                    <#if document.keyStatisticsContent??>
                        <div class="row">
                            <#list document.keyStatisticsContent as item>
                                <div class="col-12 col-sm-6 col-lg-3">
                                    <div class="key-statistics__card">
                                        <#if item.imagelink??>
                                            <@hst.link var="imgSM" hippobean=item.imagelink.sm/>
                                            <div class="key-statistics__card__image lazyload" data-bg="${imgSM}"></div>
                                        </#if>
                                        <#if item.statistic??>
                                            <p class="key-statistics__card__title">${item.statistic?html}</p>
                                        </#if>
                                        <#if item.description??>
                                            <p class="key-statistics__card__description">${item.description?html}</p>
                                        </#if>
                                    </div>
                                </div>
                            </#list>
                        </div>
                    </#if>
                    <#if document.notes?? && document.notes?has_content>
                        <div class="row">
                            <p class="col-12 col-lg-7 mt-4 mb-0">
                                <small>${document.notes?html}</small>
                            </p>
                        </div>
                    </#if>
                </div>
            </div>
        </article>
    </div>
</#macro>
