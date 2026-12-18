<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="theme-color" content="#700e57">

<#assign requestUrl = '${(hstRequestContext.getServletRequest().getRequestURL())?replace(hstRequestContext.getServletRequest().getContextPath(),"")?replace("http","https")}' />
<link rel="canonical" href="${requestUrl}" />

<link href="https://fonts.googleapis.com/css?family=Source+Sans+Pro:400,600&display=swap" rel="stylesheet" type="text/css">
<link rel="stylesheet" href="<@hst.webfile path="/assets/dist/styles/global/index.css"/>" type="text/css"/>
<link rel="icon" type="image/png" href="<@hst.webfile path="/assets/dist/images/icons/32x32.png"/>" sizes="32x32">
<link rel="icon" type="image/png" href="<@hst.webfile path="/assets/dist/images/icons/96x96.png"/>" sizes="96x96">
<link rel="preload" as="font" type="font/woff" crossorigin href="<@hst.webfile path="/assets/dist/iconfonts/icons-global.woff"/>" />
<script>
    <#--  No JS  -->
    document.documentElement.className = document.documentElement.className.replace("no-js","js");

    <#--  Paths  -->
    var VS = {paths:{}};
    VS.paths.root = '<@hst.link siteMapItemRefId="root" fullyQualified=true />';
    VS.paths.webfiles = '<@hst.webfile path="/" fullyQualified=true />';
    VS.isCmsRequest = <#if hstRequest.requestContext.channelManagerPreviewRequest>true<#else>false</#if>;
</script>
<#if hstRequest.requestContext.channelManagerPreviewRequest>
    <link rel="stylesheet" href="<@hst.webfile path="/assets/cms/request.css"/>" type="text/css"/>
</#if>

<script>
    // Checks if a given dataLayer event represents either Civic loading or cookie
    // permissions updating, and fires off events for the component library.
    const checkEvent = (event) => {
        if (event === 'cookie_permission_loaded') {
            setTimeout(() => {
                window.dispatchEvent(new Event('cookieManagerLoaded'));
            });
        }

        if (event === 'cookie_permission_changed') {
            setTimeout(() => {
                window.dispatchEvent(new Event('cookiesUpdated'));
            });
        }
    }

    // To avoid an awkward race condition, we need to check if civic was loaded before we find the
    // datalayer, as well as listening for it being loaded afterwards.
    const checkIfCivicLoaded = () => {
        for (let x = 0; x < window.dataLayer.length; x++) {
            const dataLayerEvent = window.dataLayer[x];

            const eventString = dataLayerEvent?.value?.event ?? dataLayerEvent?.event ?? '';

            checkEvent(eventString);
        }
    };

    const attachCivicEvents = (counter = 1) => {
        if (counter < 20) {
            if (typeof window !== 'undefined' && window.google_tag_manager) {
                checkIfCivicLoaded();

                // GTM can't call browser events directly, so we need to listen for events on the
                // datalayer and then latch our code onto those.
                const originalDataLayerPush = window.dataLayer.push;

                window.dataLayer.push = (arg) => {
                    let res = null;

                    if (arg && arg !== null && typeof arg !== 'undefined') {
                        res = originalDataLayerPush.apply(window.dataLayer, [arg]);

                        const eventString = arg.event || (arg.value && arg.value.event) || '';

                        checkEvent(eventString);

                        return res;
                    }

                    return originalDataLayerPush.apply(window.dataLayer, [arg]);
                };
            } else {
                setTimeout(() => {
                    attachCivicEvents(counter + 1);
                }, 500);
            }
        }
    };
</script>

<@hst.headContributions categoryIncludes="gtm"/>
<script>(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start': new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0], j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src='https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);})(window,document,'script','dataLayer','GTM-N7DLK8');</script>

<script>attachCivicEvents();</script>

<@hst.headContributions categoryExcludes="htmlBodyEnd, gtm" xhtml=true/>
<link rel="stylesheet" href="https://customer.cludo.com/assets/623/11654/cludo-search-v2.min.css" type="text/css">
