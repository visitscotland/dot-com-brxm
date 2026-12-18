<#macro pageBreadcrumb breadcrumb="">
    <nav class="page-breadcrumb" aria-label="Breadcrumb" data-test="breadcrumb">
        <ul>
            <li><a href="<@hst.link siteMapItemRefId='root'/>">Home</a></li>
            <#if breadcrumb?has_content && breadcrumb?? && breadcrumb.items??>
                <#list breadcrumb.items as item>
                    <#if item.link.notFound && (breadcrumb.linkNotFoundMode=='hide' || breadcrumb.linkNotFoundMode=='unlink')>
                        <#if breadcrumb.linkNotFoundMode=='unlink'>
                            <li><a>${item.title?html}</a></li>
                        </#if>
                    <#else>
                        <@hst.link var="link" link=item.link/>
                        <li>
                            <a <#sep>href="${link}"</#sep> <#if !item_has_next>aria-current="page"</#if>>${item.title?html}</a>
                        </li>
                    </#if>
                </#list>
            </#if>
        </ul>
    </nav>
</#macro>
