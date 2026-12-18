<#macro pageFooter document>

    <#--  <div class="container">
        <div class="row justify-content-lg-center mb-4">
            <div class="col-12 col-lg-8">

                <@hst.setBundle basename="taxonomy.regions"/>
                <#if document.regions??>
                    <div data-test="meta-region">
                        <#list document.regions as region>
                            <@fmt.message key="${region}"/><#sep>,
                        </#list>
                    </div>
                </#if>

                <@hst.setBundle basename="taxonomy.newscategories"/>
                <#if document.categories??>
                    <div data-test="meta-categories">
                        <#list document.categories as category>
                            <@fmt.message key="${category}"/><#sep>,
                        </#list>
                    </div>
                </#if>

            </div>
        </div>
    </div>  -->

</#macro>
