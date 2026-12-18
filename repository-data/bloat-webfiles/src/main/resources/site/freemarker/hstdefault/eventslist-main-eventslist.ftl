<#include "../include/imports.ftl">
<#-- @ftlvariable name="item" type="com.visitscotland.hippo.org.beans.EventsDocument" -->
<#-- @ftlvariable name="pageable" type="org.onehippo.cms7.essentials.components.paging.Pageable" -->
<#-- @ftlvariable name="cparam" type="com.visitscotland.hippo.org.components.EventsFilterListComponentInfo" -->
<#-- @ftlvariable name="param" type="com.visitscotland.hippo.org.components.EventListComponentInfo" -->

<#if pageable??>
    <@requireModule key="vs-list" script="true" style="true" />

    <#assign isTTEventsComponent = false>
    <#if cparam.travelTradeEvents>
        <#assign isTTEventsComponent = true>
    </#if>

    <#assign isRTEventsComponent = false>
    <#if cparam.responsibleTourismEvents>
        <#assign isRTEventsComponent = true>
    </#if>

    <div class="background-tartan" data-test="component-events-list">
        <div class="container py-lg">
            <vs-list
                data-vue="vs-list"
                list-name="eventslist"
                :api-call-default="true"
                api="<@hst.link siteMapItemRefId="data/eventslist"/>"
                api-append-querystring="hidePastEvents=${cparam.hidePastEvents?string('true', 'false')}&pagination=${pageable.showPagination?string('true', 'false')}&travelTradeEvents=${cparam.travelTradeEvents?string('true', 'false')}&responsibleTourismEvents=${cparam.responsibleTourismEvents?string('true', 'false')}"
                :init-total-pages="${pageable.totalPages}"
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
                    timeZoneMsg:      "${label('list.components','results.time.zone.message')?replace("'", "&apos;")}",
                    pagination: {
                        previous: "${label('essentials.pagination','page.previous')?replace("'", "&apos;")}",
                        next: "${label('essentials.pagination','page.next')?replace("'", "&apos;")}",
                    }
                }'
                :page-size="${pageable.pageSize}"
                :paginate="<#if cparam.showPagination>true<#else>false</#if>"
            >
                <h2 slot="list-heading" class="my-0 mb-4">
                    <#if isTTEventsComponent>
                        ${label('events', 'events.title.travel.trade')}
                    <#else>
                        ${label('events', 'events.title.industry')}
                    </#if>
                </h2>
                <vs-list-filter
                    class="mr-2 mb-3"
                    label="${label('list.components','filter.label.event.locations')}"
                    filterkey="locations"
                    slot="list-filters"
                    :items='[
                        <#assign dropdownValuesRegions>${label('list.components','dropdown.event.locations')}</#assign>
                        <#list dropdownValuesRegions?split(",") as v>
                            { label: "${label('taxonomy.event.locations',v)?trim?replace("'", "&apos;")}", key: "${v?trim}" },
                        </#list>
                    ]'
                ></vs-list-filter>
                <#if !isTTEventsComponent && !isRTEventsComponent>
                <vs-list-filter
                    class="mr-2 mb-3"
                    label="${label('list.components','filter.label.eventstopics')}"
                    filterkey="eventtopics"
                    slot="list-filters"
                    :items='[
                        <#assign dropdownValuesEventsCategories>${label('list.components','dropdown.eventstopics')}</#assign>
                        <#list dropdownValuesEventsCategories?split(",") as v>
                            { label: "${label('taxonomy.eventstopics',v)?trim?replace("'", "&apos;")}", key: "${v?trim}" },
                        </#list>
                    ]'
                ></vs-list-filter>
                </#if>
                <#if isTTEventsComponent>
                <vs-list-filter
                    class="mr-2 mb-3"
                    label="${label('list.components','filter.label.events.themes')}"
                    filterkey="eventthemes"
                    slot="list-filters"
                    :items='[
                        <#assign dropdownValuesEventsThemes>${label('list.components','dropdown.events.themes')}</#assign>
                        <#list dropdownValuesEventsThemes?split(",") as v>
                            { label: "${label('taxonomy.event.themes',v)?trim?replace("'", "&apos;")}", key: "${v?trim}" },
                        </#list>
                    ]'
                ></vs-list-filter>
                <vs-list-filter
                    class="mr-2 mb-3"
                    label="${label('list.components','filter.label.events.suitable.for')}"
                    filterkey="eventsuitable"
                    slot="list-filters"
                    :items='[
                        <#assign dropdownValuesEventsSuitable>${label('list.components','dropdown.events.suitable.for')}</#assign>
                        <#list dropdownValuesEventsSuitable?split(",") as v>
                            { label: "${label('taxonomy.event.suitable.for',v)?trim?replace("'", "&apos;")}", key: "${v?trim}" },
                        </#list>
                    ]'
                ></vs-list-filter>
                </#if>
                <div slot="list-items">
                    <@componentList pageable />
                </div>
            </vs-list>
        </div>
    </div>
<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<#elseif editMode>
    <@editModeLabel title="Events List Component" />
</#if>

