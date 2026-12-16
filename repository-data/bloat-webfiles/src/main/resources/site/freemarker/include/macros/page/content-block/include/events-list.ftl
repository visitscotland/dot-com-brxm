<#-- @ftlvariable name="module" type="java.lang.Boolean"-->

<#macro documentEventslist module>
    <@requireModule key="vs-tabs" script="true" style="true" />
    <@requireModule key="vs-list" script="true" style="true" />

    <#-- TODO Is hidePastEvents relevant? -->
    <#assign hidePastEvents = "true">
    <#assign pageSize = module.document.pageSize >
    <#assign pagination = (pageSize gt 0)?c >

    <div class="background-auto" data-test="component-events-list">
        <@editButton module.document/>

        <div class="container py-lg">

            <vs-tabs
                :tabs="[
                    {
                        title: 'Current events',
                        id: 'tab-current',
                        slotName: 'currentContent'
                    },
                    {
                        title: 'Past events',
                        id: 'tab-past',
                        slotName: 'pastContent'
                    }
                ]"
                default-active-tab="current"
            >
                <template slot="currentContent">
                    <vs-list
                        data-vue="vs-list"
                        list-name="eventscotland-currentlist"
                        :api-call-default="true"
                        api="<@hst.link siteMapItemRefId='data/eventscotlandlist'/>"
                        api-append-querystring="hidePastEvents=${hidePastEvents}&pagination=${pagination}"
                        <#-- TODO: Review attribute init-total-pages. It doesn't affect the result but the component breaks when removed -->
                        :init-total-pages="1"
                        :labels='{
                            filtersDefault:   "${label('list.components','results.label.eventslist.default')?replace("'", "&apos;")}",
                            filtersApplied:   "${label('list.components','results.label.eventslist.withfilters')?replace("'", "&apos;")}",
                            paginationPrev:   "${label('list.components','paging.prev')?replace("'", "&apos;")}",
                            paginationNext:   "${label('list.components','paging.next')?replace("'", "&apos;")}",
                            noResults:        "${label('list.components','results.none')?replace("'", "&apos;")}",
                            downloadLabel:    "${label('list.components','results.download')?replace("'", "&apos;")}",
                            downloadFilename: "${label('list.components','results.download.filename')?replace("'", "&apos;")}",
                            seeMore:          "${label('list.components','filter.button.seemore')?replace("'", "&apos;")}",
                            seeLess:          "${label('list.components','filter.button.seeless')?replace("'", "&apos;")}",
                            pagination: {
                                previous: "${label('essentials.pagination','page.previous')?replace("'", "&apos;")}",
                                next: "${label('essentials.pagination','page.next')?replace("'", "&apos;")}",
                            }
                        }'
                        :page-size="${pageSize}"
                        :paginate="${pagination}"
                        tab-name="current"
                        :download-share=true
                    >
                        <h2 slot="list-heading" class="my-0 mb-4">${label('events', 'events.title.supported')}</h2>

                        <@esEventslistFilters />

                        <div slot="list-items">
<#--                            <@componentList pageable />-->
                        </div>
                    </vs-list>
                </template>

                <template slot="pastContent">
                    <vs-list
                        data-vue="vs-list"
                        list-name="eventscotland-pastlist"
                        :api-call-default="true"
                        api="<@hst.link siteMapItemRefId='data/eventscotlandlist'/>"
                        api-append-querystring="hideCurrentEvents=true&pagination=${pagination}"
                        <#-- TODO: Review attribute init-total-pages. It doesn't affect the result but the component breaks when removed -->
                        :init-total-pages="1"
                        :labels='{
                            filtersDefault:   "${label('list.components','results.label.eventslist.default')?replace("'", "&apos;")}",
                            filtersApplied:   "${label('list.components','results.label.eventslist.withfilters')?replace("'", "&apos;")}",
                            filtersPast:      "${label('list.components','results.label.eventslist.past')?replace("'", "&apos;")}",
                            paginationPrev:   "${label('list.components','paging.prev')?replace("'", "&apos;")}",
                            paginationNext:   "${label('list.components','paging.next')?replace("'", "&apos;")}",
                            noResults:        "${label('list.components','results.none')?replace("'", "&apos;")}",
                            downloadLabel:    "${label('list.components','results.download')?replace("'", "&apos;")}",
                            downloadFilename: "${label('list.components','results.download.filename')?replace("'", "&apos;")}",
                            pagination: {
                                previous: "${label('essentials.pagination','page.previous')?replace("'", "&apos;")}",
                                next: "${label('essentials.pagination','page.next')?replace("'", "&apos;")}",
                            }
                        }'
                        :page-size="${pageSize}"
                        :paginate="${pagination}"
                        tab-name="past"
                        :download-share=true
                    >
                        <h2 slot="list-heading" class="my-0 mb-4">${label('events', 'events.title.supported')}</h2>

                        <@esEventslistFilters />

                        <div slot="list-items">
<#--                            <@componentList pageable />-->
                        </div>
                    </vs-list>
                </template>
            </vs-tabs>
        </div>
    </div>
</#macro>
