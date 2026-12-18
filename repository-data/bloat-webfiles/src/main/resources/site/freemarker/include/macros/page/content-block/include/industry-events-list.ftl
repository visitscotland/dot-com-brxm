<#include "dropdown-filter-component.ftl">

<#-- @ftlvariable name="module" type="com.visitscotland.org.model.IndustryEventListModule" -->
<#macro documentIndustryEventslist module>
    <#assign pageSize = module.document.pageSize >
    <#assign pagination = (pageSize gt 0)?c >
    <#assign hidePastEvents = module.document.hidePastEvents>
    <#assign onlyTravelTrade = module.document.travelTrade>

    <#if onlyTravelTrade>
        <#assign noResultsMessage = " " />
    <#else>
        <#assign noResultsMessage = label('list.components','results.time.zone.message') />
    </#if>

    <@requireModule key="vs-list" script="true" style="true" />

    <div class="background-tartan" data-test="component-events-list">
        <@editButton module.document/>

        <div class="container py-lg">
            <vs-list
                data-vue="vs-list"
                list-name="eventslist"
                :api-call-default="true"
                api="<@hst.link siteMapItemRefId="data/eventslist"/>"
                api-append-querystring="hidePastEvents=${hidePastEvents?c}&pagination=${pagination}&travelTradeEvents=${onlyTravelTrade?c}"
                :init-total-pages="0"
                :labels='{
                    filtersDefault:   "${label('list.components','results.label.eventslist.default')?replace("'", "&apos;")}",
                    filtersApplied:   "${label('list.components','results.label.eventslist.withfilters')?replace("'", "&apos;")}",
                    paginationPrev:   "${label('list.components','paging.prev')?replace("'", "&apos;")}",
                    paginationNext:   "${label('list.components','paging.next')?replace("'", "&apos;")}",
                    noResults:        "${label('list.components','results.none')?replace("'", "&apos;")}",
                    downloadLabel:    "${label('list.components','results.download')?replace("'", "&apos;")}",
                    downloadFilename: "${label('list.components','results.download.filename')?replace("'", "&apos;")}",
                    eventPrice:       "${label('events','events.price')?replace("'", "&apos;")}",
                    eventVenue:       "${label('events','events.venue')?replace("'", "&apos;")}",
                    timeZoneMsg:      "${noResultsMessage?replace("'", "&apos;")}",
                    pagination: {
                    previous: "${label('essentials.pagination','page.previous')?replace("'", "&apos;")}",
                    next: "${label('essentials.pagination','page.next')?replace("'", "&apos;")}",
                    }
                    }'
                :page-size="${pageSize}"
                :paginate="${pagination}"
            >
                <h2 slot="list-heading" class="my-0 mb-4">
                    <#if module.document.title?has_content>
                        ${module.document.title?html}
                    <#elseif onlyTravelTrade>
                        ${label('events', 'events.title.travel.trade')}
                    <#else>
                        ${label('events', 'events.title.industry')}
                    </#if>
                </h2>
                <#list module.filters as filter>
                    <@filterField filter />
                </#list>

                <div slot="list-items">
                </div>
            </vs-list>
        </div>
    </div>
</#macro>
