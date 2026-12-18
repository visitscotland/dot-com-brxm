<#macro componentList pageable >
    <#if pageable?? && pageable.items?has_content>
        <div class="container" data-test="component-list" data-component-list='{"totalPages":${pageable.totalPages}}'>
            <div class="row">
                <div class="col-12">
                    <div class="cards cards--x4">
                        <#list pageable.items as item>
                            <#if item.JCRType == 'bloat:newsdocument'>
                                <@componentListItemNews item />
                            <#elseif item.JCRType == 'bloat:eventsdocument'>
                                <@componentListItemEvent item false />
                            <#elseif item.JCRType == 'bloat:TravelTradeEvent'>
                                <@componentListItemEvent item true />
                            <#elseif item.JCRType == 'bloat:eventScotlandEvent' && item.startdate??>
                                <@componentListItemEventScotland item />
                            <#elseif editMode>
                                An item of the carousel could not be rendered
                            </#if>
                        </#list>
                        <#-- Second list used to separate out the null start dates and force them to appear at end of list -->
                        <#list pageable.items as item>
                            <#if item.JCRType == 'bloat:eventScotlandEvent' && !item.startdate??>
                                <@componentListItemEventScotland item />
                            </#if>
                        </#list>
                    </div>
                </div>
            </div>
        </div>
    </#if>
</#macro>
