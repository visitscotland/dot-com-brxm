<#include "../include/imports.ftl">

<#-- @ftlvariable name="query" type="java.lang.String" -->
<#-- @ftlvariable name="pageable" type="org.onehippo.cms7.essentials.components.paging.Pageable" -->

<@hst.headContribution>
    <title>${label("essentials.searchpage", "search.seo.title")?html}</title>
</@hst.headContribution>

<section class="mb-5">
    <@componentSearch includeResults="true"/>
</section>

<@pageMetaNoIndex />
