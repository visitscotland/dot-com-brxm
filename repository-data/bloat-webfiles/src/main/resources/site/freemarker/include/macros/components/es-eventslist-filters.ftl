<#macro esEventslistFilters>
    <vs-list-filter
        :show-filter="true"
        class="mr-2 mb-3"
        label="${label('list.components','filter.label.event.locations')}"
        filterkey="locations"
        slot="list-filters"
        :items='[
            <#assign dropdownValuesLocations>${label('list.components','dropdown.event.locations')}</#assign>
            <#list dropdownValuesLocations?split(",") as v>
                { label: "${label('taxonomy.event.locations',v)?trim?replace("'", "&apos;")}", key: "${v?trim}" },
            </#list>
        ]'
    ></vs-list-filter>
    <vs-list-filter
        :show-filter="true"
        class="mr-2 mb-3"
        label="${label('list.components','filter.label.eseventtype')}"
        filterkey="eventtype"
        slot="list-filters"
        :items='[
            <#assign dropdownValuesEventsType>${label('list.components','dropdown.es.eventtype')}</#assign>
            <#list dropdownValuesEventsType?split(",") as v>
                { label: "${label('taxonomy.es.eventtype',v)?trim?replace("'", "&apos;")}", key: "${v?trim}" },
            </#list>
        ]'
    ></vs-list-filter>
    <vs-list-filter
        :show-filter="true"
        class="mr-2 mb-3"
        label="${label('list.components','filter.label.funding')}"
        filterkey="fundingprogrammes"
        slot="list-filters"
        :items='[
            <#assign dropdownValuesFundingProgramme>${label('list.components','dropdown.fundingprogrammes')}</#assign>
            <#list dropdownValuesFundingProgramme?split(",") as v>
                { label: "${label('taxonomy.fundingprogrammes',v)?trim?replace("'", "&apos;")}", key: "${v?trim}" },
            </#list>
        ]'
    ></vs-list-filter>
</#macro>
