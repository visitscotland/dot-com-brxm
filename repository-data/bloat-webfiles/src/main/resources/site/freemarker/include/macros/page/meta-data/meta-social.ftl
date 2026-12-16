<#macro pageMetaSocial >
    <#--  Twitter  -->
    <@hst.headContribution category="twitter" keyHint="twitter.document.card">
        <meta property="twitter:card" content="summary_large_image"/>
    </@hst.headContribution>

    <@hst.headContribution category="twitter" keyHint="twitter.document.site">
        <meta property="twitter:site" content="@VisitScotland"/>
    </@hst.headContribution>

    <#--  OG content  -->
    <@hst.headContribution category="OG" keyHint="og.document.type">
        <meta property="og:type" content="article" />
    </@hst.headContribution>

    <@hst.headContribution category="OG" keyHint="og.document.url">
        <#assign requestUrl = '${(hstRequestContext.getServletRequest().getRequestURL())?replace(hstRequestContext.getServletRequest().getContextPath(),"")}' />
        <meta property="og:url" content="${requestUrl?trim}" />
    </@hst.headContribution>
</#macro>
