<#macro pageMetaData document templateType>

    <#--  Setup variables per template  -->
    <#if templateType="news">
        <#assign docTitle>
            <#if document.title??>${limitText(document.title, 60, '...')} - News</#if> ${label("essentials.global", "seo.title")?html}
        </#assign>
        <#if document.summary?? && document.summary?has_content>
            <#assign docDescription>
                ${limitText(document.summary, 156, '...')}
            </#assign>
        </#if>
    <#elseif templateType="events">
        <#assign eventsTitle>
           <#if document.title??>${document.title}</#if><#if document.date??> - <@fmt.formatDate value=document.date.time type="both" pattern="dd MMM yyyy" /></#if><#if document.venue?? && document.venue?has_content> - ${document.venue}</#if>
        </#assign>

        <#assign docTitle>
            ${limitText(eventsTitle, 60, '...')} ${label("essentials.global", "seo.title")?html}
        </#assign>

        <#if document.shortdescription?? && document.shortdescription?has_content>
            <#assign docDescription>
                ${limitText(document.shortdescription, 122, '...')}<#if document.shortdescription?length gt 122>Find out more about this event now.</#if>
            </#assign>
        </#if>
    <#elseif templateType="timeline" || templateType="thankyou" || templateType="article" || templateType="twocolumn">
        <#assign docTitle>
            <#if document.seoTitle?? && document.seoTitle?has_content>
                ${document.seoTitle?html}
            <#elseif document.title??  && document.title?has_content>
                ${document.title} ${label("essentials.global", "seo.title")?html}
            </#if>
        </#assign>

        <#assign docDescription>
            <#if document.seoDescription?? && document.seoDescription?has_content>
                ${document.seoDescription?html}
            <#elseif document.summary?? && document.summary?has_content>
                ${limitText(document.summary?html, 154, '...')}
            </#if>
        </#assign>
    </#if>

    <#assign docImage>
        <#if document?? && document.image??>
            ${hstRequestContext.getHstLinkCreator().create(document.getImage().original, hstRequestContext).toUrlForm(hstRequestContext, true)}
        <#else>
            <@hst.webfile path="/assets/dist/images/placeholders/og-image-default.png"/>
        </#if>
    </#assign>


    <#--  SEO content  -->
    <#if docTitle?? && docTitle?has_content>
        <@pageMetaTitle docTitle = docTitle/>
    </#if>

    <#if docDescription?? && docDescription?has_content>
        <@pageMetaDescription docDescription = docDescription/>
    </#if>

    <#if docImage?? && docImage?has_content>
         <@pageMetaImage docImage = docImage/>
    </#if>

    <#if templateType="news">
        <@pageMetaNews regions = document.regions categories = document.categories />
    </#if>

    <@pageMetaSocial/>
</#macro>
