<#macro componentListItemNews item>
    <@hst.link var="link" hippobean=item/>
    <#if item.image??>
        <@hst.link var="cardImage" hippobean=item.image.md/>
    </#if>
    <article class="card card--news has-edit-button" data-test="component-card" aria-label="${item.title}">
        <@editButton item/>
        <div class="card__link js-clickProxy">
            <div class="card__link__image" data-test="component-card-image">
                <div class="card__link__image__background lazyload" <#if item.image??>data-bg="${cardImage}"</#if>></div>
                <div class="card__link__image__overlay"></div>
            </div>

            <div class="card__link__content">
                <#if item.title??>
                    <h3 class="card__link__content__title" data-test="component-card-title">
                        <a href="${link}">
                            ${limitText(item.title, 90)}
                        </a>
                    </h3>
                </#if>
                <#if item.date.time??>
                    <div class="card__link__content__date" data-test="component-card-date">
                        <@fmt.formatDate value=item.date.time pattern="dd/MM/yyyy"/>
                    </div>
                </#if>
                <#if item.summary?? && item.summary?length gt 0>
                    <p class="card__link__content__summary" data-test="component-card-summary">${limitText(item.summary, 150)}</p>
                </#if>
            </div>
            <div class="card__link__footer" data-test="component-card-summary">
                <p class="card__link__footer__tags">
                    <@hst.setBundle basename="taxonomy.regions"/>
                    <#list item.regions as region>
                        <#if region?index < 2>
                            <@fmt.message key="${region}"/><#sep>,
                        <#elseif region?index == 2>
                            <@fmt.message key="${region}"/>...
                        </#if>
                    </#list>
                </p>
            </div>
        </div>
    </article>
</#macro>
