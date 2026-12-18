<#macro componentListItemEvent item isTravelTrade>
    <@hst.link var="link" hippobean=item/>
    <#if item.image??>
        <@hst.link var="cardImage" hippobean=item.image.md/>
    </#if>

    <article class="card card--event<#if isTravelTrade> card--traveltrade</#if>" data-test="component-card-event" aria-label="${item.title}">
        <@editButton item/>
        <div class="card__link js-clickProxy">
            <div class="card__link__content">
                <#if item.title??>
                    <h3 class="card__link__content__title">
                        <a href="${link}">
                            ${limitText(item.title, 90)}
                        </a>
                    </h3>
                </#if>
                <#if item.date?? && item.date.time?? && !isTravelTrade>
                    <div class="card__link__content__date">
                        <@fmt.formatDate value=item.date.time pattern="dd MMM yyyy" var="startDate"/>
                        <#if item.endDate??>
                            <@fmt.formatDate value=item.endDate.time pattern="dd MMM yyyy" var="endDate"/>
                        </#if>
                        <#if startDate != endDate>
                            <span class="card__link__content__date__from">${label("events", "events.from")?html}</span>
                        </#if>
                        <span class="card__link__content__date__day"><@fmt.formatDate value=item.date.time pattern="dd"/></span>
                        <span class="card__link__content__date__month"><@fmt.formatDate value=item.date.time pattern="MMM"/></span>
                    </div>
                </#if>

                <#assign descriptionText='' />
                <#if item.shortdescription?? && item.shortdescription?length gt 0>
                    <#--
                        TODO: ADD A MAXIMUM TEXT SIZE VALIDATOR?
                        TODO: TEST THE FOLLOWWING LINE
                        <#assign descriptionText = limitText(item.shortdescription, isTravelTrade?130:150) />
                    -->
                    <#if isTravelTrade>
                        <#assign descriptionText>${limitText(item.shortdescription, 130)}</#assign>
                    <#else >
                        <#assign descriptionText>${limitText(item.shortdescription, 150)}</#assign>
                    </#if>
                </#if>
                <p class="card__link__content__description">${descriptionText}</p>

                <div class="card__link__content__meta">
                    <#if item.date?? && item.date.time??>
                        <#if isTravelTrade>
                            <@fmt.formatDate value=item.date.time pattern="dd MMM" var="startDate"/>
                            <@fmt.formatDate value=item.date.time pattern="yyyy" var="startYear" />
                            <#assign displayDate>${startDate} ${startYear}</#assign>
                            <#if item.endDate??>
                                <@fmt.formatDate value=item.endDate.time pattern="dd MMM" var="endDate"/>
                                <@fmt.formatDate value=item.endDate.time pattern="yyyy" var="endYear" />

                                <#if startDate != endDate && startYear == endYear>
                                    <#assign displayDate>${startDate} - ${endDate} ${endYear}</#assign>
                                <#elseif startYear != endYear>
                                    <#assign displayDate>${startDate} ${startYear} - ${endDate} ${endYear}</#assign>
                                </#if>
                            </#if>
                            <p>
                                <span class="card__highlighted">${label("events", "events.date")?html}</span>
                                ${displayDate}
                            </p>
                        </#if>
                        <@fmt.formatDate value=item.date.time pattern="H:mm" var="startTime" />
                        <@fmt.formatDate value=item.endDate.time pattern="H:mm" var="endTime" />
                        <#if startTime != "0:00" && endTime != "0:00">
                            <p>
                                <span class="card__highlighted">${label("events", "events.time")?html}</span>
                                ${startTime} - ${endTime}
                            </p>
                        </#if>
                    </#if>
                    <#if item.price?? && item.price?has_content>
                        <p>
                            <span class="card__highlighted">${label("events", "events.price")?html}</span>
                            ${item.price}
                            <#if !item.includesvat>${label("events", "events.vat")?html}</#if>
                        </p>
                    </#if>
                    <#if item.venue?? && item.venue?length gt 0>
                        <p><span class="card__highlighted">Venue</span> ${item.venue}</p>
                    </#if>
                </div>

            </div>
        </div>
    </article>
</#macro>
