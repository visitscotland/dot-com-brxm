<#macro pageMetaDescription docDescription>
    <@hst.headContribution category="SEO" keyHint="hst.seo.document.description">
        <meta name="description" content="${docDescription?html?trim}"/>
    </@hst.headContribution>

    <@hst.headContribution category="twitter" keyHint="twitter.document.description">
        <meta property="twitter:description" content="${docDescription?html?trim}"/>
    </@hst.headContribution>

    <@hst.headContribution category="OG" keyHint="og.document.description">
        <meta property="og:description" content="${docDescription?html?trim}" />
    </@hst.headContribution>
</#macro>
