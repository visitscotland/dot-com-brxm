<#macro pageMetaNews regions categories>
    <#--  These custom meta tags are used for Cludo serach  -->

    <#-- Create a string of the the news article regions and add it to a custom meta tag  -->
    <#assign newsRegions = "" />
    <@hst.setBundle basename="taxonomy.regions"/>

    <#--  Add the individual categories to the one string,
          using a pipe to separate the categories -->
    <#list regions as region>
        <#if region?index != 0>
            <#assign newsRegions += "|" />
        </#if>
        <#assign newsRegions>${newsRegions}<@fmt.message key="${region}"/></#assign>
    </#list>

    <#--  Add the meta tag to the page head  -->
    <@hst.headContribution category="news" keyHint="news.regions">
        <meta name="newsRegions" value="${newsRegions?html}" />
    </@hst.headContribution>

    <#-- Create a string of the the news article categories and add it to a custom meta tag  -->
    <#assign newsCategories = "" />
    <@hst.setBundle basename="taxonomy.newscategories"/>

    <#--  Add the individual categories to the one string,
          using a pipe to separate the categories -->
    <#list categories as category>
        <#if category?index != 0>
            <#assign newsCategories += "|" />
        </#if>
        <#assign newsCategories>${newsCategories}<@fmt.message key="${category}"/></#assign>
    </#list>

    <#--  Add the meta tag to the page head  -->
    <@hst.headContribution category="news" keyHint="news.categories">
        <meta name="newsCategories" value="${newsCategories?html}" />
    </@hst.headContribution>
</#macro>
