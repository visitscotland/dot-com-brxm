<#macro filterField filter>
    <vs-list-filter
        class="mr-2 mb-3"
        label="${filter.text}"
        filterkey="${filter.id}"
        slot="list-filters"
        :items='[
        <#list filter.options?keys as key>
            { label: "${filter.options[key]?replace("'", "&apos;")}", key: "${key}" },
        </#list>
            ]'
    ></vs-list-filter>
</#macro>
