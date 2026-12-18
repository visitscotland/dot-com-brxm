<#macro pageMetaImage docImage>
    <@hst.headContribution category="twitter" keyHint="twitter.document.image">
        <meta property="twitter:image" content="${docImage?trim}" />
    </@hst.headContribution>

    <@hst.headContribution category="OG" keyHint="og.document.image">
        <meta property="og:image" content="${docImage?trim}" />
    </@hst.headContribution>
</#macro>
