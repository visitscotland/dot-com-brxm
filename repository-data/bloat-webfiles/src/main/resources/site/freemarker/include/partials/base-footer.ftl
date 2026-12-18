<footer id="footer">
    <@hst.include ref="footer"/>
</footer>
<link rel="stylesheet" href="<@hst.webfile path="assets/dist/iconfonts/icons-global.css"/>" />

<script defer src="<@hst.webfile path="assets/dist/scripts/global/global.bundle.js"/>"></script>
<@hst.headContributions categoryIncludes="htmlBodyEnd" xhtml=true/>

<script type="text/javascript" src="https://customer.cludo.com/scripts/bundles/search-script.js"></script>
<script>
    var cludo_engineId = 11654; //Engine ID
    var cludo_language = 'en'; //Language
    var cludo_searchUrl = '<@hst.link siteMapItemRefId="search" />'; //Search URL
</script>
<script type="text/javascript" src="https://customer.cludo.com/assets/623/11654/cludo-helper.js"></script>
