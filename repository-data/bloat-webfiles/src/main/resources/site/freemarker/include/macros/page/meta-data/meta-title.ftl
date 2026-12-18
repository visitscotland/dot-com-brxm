<#macro pageMetaTitle docTitle>
    <@hst.headContribution category="SEO" keyHint="hst.seo.document.title">
        <title>${docTitle?html?trim}</title>
    </@hst.headContribution>

    <@hst.headContribution category="twitter" keyHint="twitter.document.title">
        <meta property="twitter:title" content="${docTitle?html?trim}"/>
    </@hst.headContribution>

    <@hst.headContribution category="OG" keyHint="og.document.title">
        <meta property="og:title" content="${docTitle?html?trim}" />
    </@hst.headContribution>
</#macro>
