<#macro componentListItemEventScotland item>
    <@hst.link var="link" hippobean=item/>

    <#if item.image??>
        <@hst.link var="cardImage" hippobean=item.image.md/>
    <#else>
        <@hst.webfile path="/assets/dist/images/placeholders/stps-logo.jpg" var="cardImage"/>
    </#if>

    <#assign isPastEvent = item.isEventInPast()>

    <article class="card card--eventscotland" data-test="component-card-eventscotland" aria-label="${item.title}">
        <@editButton item/>
        <#if item.title?? && item.url?has_content && !isPastEvent>
            <div class="card__link js-clickProxy">
        <#else>
            <div class="card__link">
        </#if>

            <div class="card__link__image" data-test="component-card-image">
                <div class="card__link__image__background lazyload" <#if cardImage??>data-bg="${cardImage}"</#if>></div>
                <div class="card__link__image__overlay"></div>
				<#if (item.image.credit)??>
					<div class="card__link__image__credit">
						<p class="card__link__image__credit-text">${limitText(item.image.credit, 36)}</p>
					</div>
				</#if>

            </div>

            <div class="card__link__content">
                <#if item.title?? && item.url?has_content && !isPastEvent>
                    <h3 class="card__link__content__title">
                        <a href="${item.url}">
                            ${limitText(item.title, 90)}
                        </a>
                    </h3>
                <#else>
                    <#if item.title??>
                        <h3 class="card__link__content__title">
                            ${limitText(item.title, 90)}
                        </h3>
                    </#if>
                </#if>

                <p class="card__link__content__date">
                    <span class="card__highlighted">${label("events", "events.when")?html}</span>
                    <span class="card__date">
                        <#if item.startdate??>
                            <@fmt.formatDate value=item.startdate.time pattern="dd/MM/yyyy" var="startDate"/>

                            <#if item.enddate??>
                                <@fmt.formatDate value=item.enddate.time pattern="dd/MM/yyyy" var="endDate"/>
                            </#if>

                            ${startDate}
                            <#if endDate?? && startDate != endDate>
                                - ${endDate}
                            </#if>
                        <#else>
                            ${label("events", "events.tbc")?html}
                        </#if>
                    </span>
                </p>

                <#if item.location??>
                    <p class="card__link__content__location">
                        <span class="card__highlighted">${label("events", "events.where")?html}</span>
                        <span class="card__location">${item.location}</span>
                    </p>
                </#if>

                <#if item.summary?? && item.summary?length gt 0>
                    <p class="card__link__content__summary" data-test="component-card-summary">
                        ${limitText(item.summary, 120)}
                    </p>
                    <#if item.url?has_content && !isPastEvent>
                        <p class="card__highlighted card__link__content__visit-site">
                            ${label("events", "events.visitsite")?html}
                        </p>
                    </#if>
                </#if>
            </div>
        <#if item.url?has_content>
            </a>
        <#else>
            </div>
        </#if>
    </article>
</#macro>
