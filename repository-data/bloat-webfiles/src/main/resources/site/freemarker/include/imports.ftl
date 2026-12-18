<#compress>

<#assign hst=JspTaglibs["http://www.hippoecm.org/jsp/hst/core"] >
<#assign fmt=JspTaglibs ["http://java.sun.com/jsp/jstl/fmt"] >

<@hst.defineObjects />
<@hst.setBundle basename="essentials.global"/>

<#--
    Links
-->

<@hst.link var="linkHomepage" siteMapItemRefId="root"/>

<#--
    Macros
-->

<#include "./macros/helpers.ftl">

<#--  Components  -->

<#include "./macros/components/anchorLinkList.ftl">
<#include "./macros/components/ctaButton.ftl">
<#include "./macros/components/es-eventslist-filters.ftl">
<#include "./macros/components/list.ftl">
<#include "./macros/components/list-item-news.ftl">
<#include "./macros/components/list-item-event.ftl">
<#include "./macros/components/list-item-eventscotland.ftl">
<#include "./macros/components/list-item-contact.ftl">
<#include "./macros/components/list-item-funding.ftl">
<#include "./macros/components/search.ftl">
<#include "./macros/components/timeline-entry.ftl">
<#include "./macros/components/timeline-decade.ftl">
<#include "./macros/components/timeline.ftl">

<#--  Documents  -->

<#include "./macros/documents/accordion-group.ftl">
<#include "./macros/documents/accordion-item.ftl">
<#include "./macros/documents/alert-banner.ftl">
<#include "./macros/documents/banner.ftl">
<#include "./macros/documents/banner-cta.ftl">
<#include "./macros/documents/banner-splitblock.ftl">
<#include "./macros/documents/card-item.ftl">
<#include "./macros/documents/card-list.ftl">
<#include "./macros/documents/content-list.ftl">
<#include "./macros/documents/dev.ftl">
<#include "./macros/documents/download.ftl">
<#include "./macros/documents/external-links.ftl">
<#include "./macros/documents/gallery.ftl">
<#include "./macros/documents/introduction.ftl">
<#include "./macros/documents/key-benefits.ftl">
<#include "./macros/documents/key-statistics.ftl">
<#include "./macros/documents/navigation-grid.ftl">
<#include "./macros/documents/newsletter.ftl">
<#include "./macros/documents/split-block.ftl">
<#include "./macros/documents/step-by-step.ftl">
<#include "./macros/documents/step-by-step-item.ftl">
<#include "./macros/documents/ugc.ftl">
<#include "./macros/documents/video.ftl">
<#include "./macros/documents/content-form.ftl">

<#--  Forms  -->

<#include "./macros/forms/form-buttons.ftl">
<#include "./macros/forms/form-fields.ftl">
<#include "./macros/forms/form-fields-groups.ftl">
<#include "./macros/forms/page-menu.ftl">
<#include "./macros/forms/review-page-img-desc.ftl">
<#include "./macros/forms/review-page-fields.ftl">
<#include "./macros/forms/review-page.ftl">

<#--  Page  -->
<#include "./macros/page/meta-data/meta-description.ftl">
<#include "./macros/page/meta-data/meta-image.ftl">
<#include "./macros/page/meta-data/meta-noindex.ftl">
<#include "./macros/page/meta-data/meta-social.ftl">
<#include "./macros/page/meta-data/meta-title.ftl">
<#include "./macros/page/meta-data/meta-news.ftl">
<#include "./macros/page/page-banner.ftl">
<#include "./macros/page/page-bar.ftl">
<#include "./macros/page/page-breadcrumb.ftl">
<#include "./macros/page/page-contact.ftl">
<#include "./macros/page/page-content-blocks.ftl">
<#include "./macros/page/page-download-pdf-btn.ftl">
<#include "./macros/page/page-download-pdf-modal.ftl">
<#include "./macros/page/page-es-bar.ftl">
<#include "./macros/page/page-external-links.ftl">
<#include "./macros/page/page-footer.ftl">
<#include "./macros/page/page-header.ftl">
<#include "./macros/page/page-items.ftl">
<#include "./macros/page/page-meta-data.ftl">
<#include "./macros/page/page-related-documents.ftl">
<#include "./macros/page/page-share.ftl">
<#include "./macros/page/page-summary.ftl">
<#include "./macros/page/page-svg-definitions.ftl">

</#compress>
