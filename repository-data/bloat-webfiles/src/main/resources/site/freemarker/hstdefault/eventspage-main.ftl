<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.EventsDocument" -->
<#macro eventPage type="default">
    <#if document??>
    <@hst.link var="link" hippobean=document />
    <article class="has-edit-button" aria-label="Event article">
        <div class="event<#if type == "traveltrade"> event--traveltrade</#if>">
            <svg class="d-none d-lg-block event__header-logo" width="100" height="100" viewBox="0 0 70 100">
                <use xlink:href="#svg-vs-thistle" />
            </svg>
            <div class="event__container">
                <div class="row">
                    <div class="col">
                        <div class="event__content">
                            <div class="event__content__heading">
                            <#if type != "traveltrade">
                                <div class="event__content__heading__date">
                                    <span class="event__content__heading__date__day">
                                        <@fmt.formatDate value=document.date.time type="date" pattern="dd" />
                                    </span>
                                    <span class="event__content__heading__date__month">
                                        <@fmt.formatDate value=document.date.time type="date" pattern="MMM" />
                                    </span>
                                </div>
                            </#if>
                            <#if document.title??>
                                <div class="col-10 offset-lg-1">
                                    <h2 data-test="page-event-title">${document.title?html}</h2>
                                </div>
                            </#if>
                            </div>
                            <div class="col-lg-10 offset-lg-1">
                                <@hst.setBundle basename="events" />
                                <div class="row event__content__details">
                                    <div class="col-lg-6">
                                        <dl class="row">
                                        <#if document.date?? && document.date?length gt 0>
                                            <#if type == "traveltrade">
                                                <@fmt.formatDate value=document.date.time pattern="dd MMM" var="startDate"/>
                                                <@fmt.formatDate value=document.date.time pattern="yyyy" var="startYear" />
                                                <#assign displayDate>${startDate} ${startYear}</#assign>
                                                <#if document.endDate??>
                                                    <@fmt.formatDate value=document.endDate.time pattern="dd MMM" var="endDate"/>
                                                    <@fmt.formatDate value=document.endDate.time pattern="yyyy" var="endYear" />

                                                    <#if startDate != endDate && startYear == endYear>
                                                        <#assign displayDate>${startDate} - ${endDate} ${endYear}</#assign>
                                                    <#elseif startYear != endYear>
                                                        <#assign displayDate>${startDate} ${startYear} - ${endDate} ${endYear}</#assign>
                                                    </#if>
                                                </#if>
                                                <dt class="col-3 col-sm-2">
                                                    ${label("events", "events.date")?html}
                                                </dt>
                                                <dd class="col-9 col-sm-10">
                                                    ${displayDate}
                                                </dd>

                                                <@fmt.formatDate value=document.date.time pattern="H:mm" var="startTime" />
                                                <@fmt.formatDate value=document.endDate.time pattern="H:mm" var="endTime" />

                                                <#if startTime != "0:00" && endTime != "0:00">
                                                    <dt class="col-3 col-sm-2">
                                                        ${label("events", "events.time")?html}
                                                    </dt>
                                                    <dd class="col-9 col-sm-10">
                                                        ${startTime} - ${endTime}
                                                    </dd>
                                                </#if>

                                            <#else>
                                                <dt class="col-3 col-sm-2<#if type != "traveltrade"> text-sm-right</#if>">
                                                    ${label("events", "events.from")?html}
                                                </dt>
                                                <dd class="col-9 col-sm-10">
                                                    <@fmt.formatDate value=document.date.time type="both" pattern="dd MMM yyyy HH:mm" />
                                                </dd>
                                            </#if>
                                        </#if>
                                        <#if document.endDate?? && document.endDate?length gt 0 && type != "traveltrade">
                                            <dt class="col-3 col-sm-2<#if type != "traveltrade"> text-sm-right</#if>">
                                                ${label("events", "events.to")?html}
                                            </dt>
                                            <dd class="col-9 col-sm-10">
                                                <@fmt.formatDate value=document.endDate.time type="both" pattern="dd MMM yyyy HH:mm" />
                                            </dd>
                                        </#if>
                                        <#if document.price?? && document.price?has_content>
                                            <dt class="col-3 col-sm-2<#if type != "traveltrade"> text-sm-right</#if>">
                                                ${label("events", "events.price")?html}
                                            </dt>
                                            <dd class="col-9 col-sm-10">
                                                ${document.price?html}
                                                <#if !document.includesvat>
                                                    ${label("events", "events.vat")?html}
                                                </#if>
                                            </dd>
                                        </#if>
                                        <#if document.venue?? && document.venue?length gt 0>
                                            <dt class="col-3 col-sm-2<#if type != "traveltrade"> text-sm-right</#if>">
                                                ${label("events", "events.venue")?html}
                                            </dt>
                                            <dd class="col-9 col-sm-10">
                                                ${document.venue?html}
                                            </dd>
                                        </#if>
                                        </dl>
                                        <#if document.bookingurl?? && document.bookingurl?has_content>
                                            <a class="button button--icon-right<#if document.bookingLinkStyle?? && document.bookingLinkStyle='Secondary'> button--keyline</#if>" href="${document.bookingurl}">
                                                ${label("events", "events.book")?html}
                                                <i class="icon icon-arrow-right"></i>
                                            </a>
                                        </#if>
                                    </div>
                                    <#if document.image?? && document.image.original??>
                                        <div class="col-lg-6 d-none d-lg-block">
                                            <@hst.link var="img" hippobean=document.image.original/>
                                            <figure>
                                                <img width="1280" height="853" src="${img?html}" title="${document.image.fileName?html}" alt="${document.image.fileName?html}" loading="lazy"/>
                                                <#if document.image.description??>
                                                    <figcaption>${document.image.description?html}</figcaption>
                                                </#if>
                                            </figure>
                                        </div>
                                    </#if>
                                </div>
                                <div class="event__content__description">
                                    <#if document.longdescription?? && document.longdescription?length gt 0>
                                        <@hst.html hippohtml=document.longdescription/>
                                    </#if>
                                </div>
                                <div class="event__content__contact">
                                    <#if document.organiser?? && document.organiser?length gt 0>
                                        <h3>${label("events", "events.contact")?html}</h3>
                                    </#if>
                                    <div class="row">
                                        <#if document.organiser?? && document.organiser?length gt 0>
                                            <div class="col-lg-4 mb-3">
                                                <@autoBr document.organiser />
                                            </div>
                                        </#if>
                                        <div class="col-lg-4">
                                            <#if document.emailaddress?? && document.emailaddress?length gt 0>
                                                <p class="mb-1">
                                                    <a href="mailto:${document.emailaddress?html}">
                                                        <span>
                                                            <i class="icon icon-email"></i>
                                                        </span>
                                                        ${document.emailaddress}
                                                    </a>
                                                </p>
                                            </#if>
                                            <#if document.phone?? && document.phone?length gt 0>
                                                <p class="mb-1">
                                                    <a href="tel:${document.phone?replace(' ', '')}">
                                                    <span>
                                                        <i class="icon icon-phone"></i>
                                                    </span>
                                                    ${document.phone?html}
                                                    </a>
                                                </p>
                                            </#if>
                                            <#if document.website?? && document.website?length gt 0>
                                                <p class="mb-1">
                                                    <a href="${document.website}">
                                                        ${document.website?html}
                                                    </a>
                                                </p>
                                            </#if>
                                        </div>
                                    </div>
                                </div>
                                <#if type == "traveltrade">
                                    <div class="row event__content__footer">
                                        <div class="col-xl-4">
                                            <h4>${label("events", "events.whoisitfor")}</h4>
                                            <#if document.suitability??>
                                                <#list document.suitability as key>
                                                    <span class="tag">${ttSuitability[key]?html}</span>
                                                </#list>
                                            </#if>
                                        </div>
                                        <div class="col-xl-4">
                                            <h4>${label("events", "events.topic")?html}</h4>
                                            <#if document.themes??>
                                                <#list document.themes as key>
                                                    <span class="tag">${ttThemes[key]?html}</span>
                                                </#list>
                                            </#if>
                                        </div>
                                        <div class="col-xl-4">
                                            <h4>${label("events", "events.region")?html}</h4>
                                            <#if document.locations??>
                                                <#list document.locations as key>
                                                    <span class="tag">
                                                        ${ttLocations[key]?html}
                                                    </span>
                                                </#list>
                                            </#if>
                                        </div>
                                    </div>
                                <#else>
                                    <div class="row event__content__footer">
                                        <div class="col-xl-4">
                                            <h4>
                                                <@fmt.message key="events.whoisitfor" />
                                            </h4>
                                            <#if document.businesstypes??>
                                                <#list document.businesstypes as businessType>
                                                    <span class="tag">${label("taxonomy.eventsbusinesstypes", "${businessType}")?html}</span>
                                                </#list>
                                            </#if>
                                        </div>
                                        <div class="col-xl-4">
                                            <h4>${label("events", "events.topic")?html}</h4>
                                            <#if document.eventtopics??>
                                                <@hst.setBundle basename="taxonomy.eventstopics" />
                                                <#list document.eventtopics as topic>
                                                    <span class="tag">
                                                        <@fmt.message key="${topic}" />
                                                    </span>
                                                </#list>
                                            </#if>
                                        </div>
                                        <div class="col-xl-4">
                                            <h4>${label("events", "events.region")?html}</h4>
                                            <#if document.locations??>
                                                <@hst.setBundle basename="taxonomy.event.locations" />
                                                <#list document.locations as location>
                                                    <span class="tag">
                                                        <@fmt.message key="${location}" />
                                                    </span>
                                                </#list>
                                            </#if>
                                        </div>
                                    </div>
                                </#if>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </article>

    <@pageMetaData document=document templateType="events"/>

    </#if>
</#macro>
