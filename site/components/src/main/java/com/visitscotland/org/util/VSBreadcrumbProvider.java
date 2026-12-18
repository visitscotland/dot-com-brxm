package com.visitscotland.org.util;


import org.hippoecm.hst.component.support.bean.BaseHstComponent;
import org.hippoecm.hst.configuration.sitemap.HstSiteMapItem;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.request.ResolvedSiteMapItem;
import org.hippoecm.hst.core.sitemenu.HstSiteMenuItem;
import org.onehippo.forge.breadcrumb.components.BreadcrumbProvider;
import org.onehippo.forge.breadcrumb.om.BreadcrumbItem;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;


public class VSBreadcrumbProvider extends BreadcrumbProvider {

    public static final String HST_PAGES_PAGENOTFOUND_BREADCRUMB = "pagenotfound-breadcrumb";
    public static final String HST_PAGES_STANDARDPAGE = "hst:pages/standardpage";
    private final boolean addContentBased;
    private boolean addTrailingDocumentOnly = false;

    /**
     //     * Constructor
     //     *
     //     * @param component component that creates this provider
     //     */
    public VSBreadcrumbProvider(BaseHstComponent component) {
        super(component);
        this.addContentBased = Boolean.valueOf(component.getComponentParameter(PARAMETER_ADD_CONTENT_BASED));
    }


    /**
     //     * Generate the trailing breadcrumb items. By default, the trailing items are derived from the bean structure of the
     //     * resolved sitemap item of the current request.
     //     *
     //     * @param request                 HST request
     //     * @param deepestExpandedMenuItem HST menu item
     //     * @return list of trailing breadcrumb items
     //     */
    @Override
    protected List<BreadcrumbItem> getContentBreadcrumbItems(HstRequest request, HstSiteMenuItem deepestExpandedMenuItem) {
        final List<BreadcrumbItem> items = new ArrayList<>();

        final ResolvedSiteMapItem currentSmi = request.getRequestContext().getResolvedSiteMapItem();
        final HippoBean currentBean = getBeanForResolvedSiteMapItem(request, currentSmi);

        if (currentBean != null) {

            if (deepestExpandedMenuItem != null) {
                final ResolvedSiteMapItem deepestExpandedmenuItemSmi = deepestExpandedMenuItem.resolveToSiteMapItem();
                final HippoBean deepestExpandedMenuItemBean = getBeanForResolvedSiteMapItem(request, deepestExpandedmenuItemSmi);

                if (addTrailingDocumentOnly) {
                    addTrailingDocument(items, currentBean, deepestExpandedMenuItemBean, request);
                } else {
                    if (deepestExpandedMenuItemBean != null) {

                        // deepest menu item bean must be (not same) AND ancestor of the current bean
                        if (!deepestExpandedMenuItemBean.isSelf(currentBean)) {

                            boolean addTrailingItems = deepestExpandedMenuItemBean.isAncestor(currentBean) ||
                                                       (deepestExpandedMenuItemBean.isHippoDocumentBean() && deepestExpandedMenuItemBean.getParentBean() != null &&
                                                        deepestExpandedMenuItemBean.getParentBean().isAncestor(currentBean));

                            if (addTrailingItems) {
                                // add trailing items based on content structure
                                addAncestorBasedParentItems(items,
                                    currentBean,
                                    deepestExpandedMenuItemBean.isHippoDocumentBean() ? deepestExpandedMenuItemBean.getParentBean() : deepestExpandedMenuItemBean,
                                    request);
                            } else {
                                if (currentSmi.getHstSiteMapItem().getComponentConfigurationId().equals(HST_PAGES_STANDARDPAGE)) {
                                    final BreadcrumbItem item = getBreadcrumbItem(request, currentBean);
                                    if ((item != null) && (item.getLink() != null) && !item.getLink().isNotFound()) {
                                        items.add(item);
                                    }
                                }
                            }
                        }
                    }
                    // try to determine parent steps based on path info in case the
                    // menuItemBean is not an ancestor, which occurs for instance
                    // when faceted navigation is used on the menu item
                    else {
                        addURLBasedParentItems(items, currentBean, currentSmi, deepestExpandedmenuItemSmi, request);
                    }
                }
            } else if (this.addContentBased) {
                addContentBasedItems(items, currentBean, currentSmi, request);
            }
        }

        Collections.reverse(items);

        return items;
    }


    /**
     * Post processes the breadcrumb items to check if the contained link points to the pagenotfound hst:page. If so, it
     * sets the notFound flag in that link
     *
     * @param items   list of breadcrumb items
     * @param request HST request
     */
    @Override
    protected void postProcessItemsForNotFoundLinks(HstRequest request, List<BreadcrumbItem> items) {
        for (BreadcrumbItem item : items) {
            HstSiteMapItem hstSiteMapItem = item.getLink().getHstSiteMapItem();
            if (hstSiteMapItem != null) {
                if (hstSiteMapItem.getComponentConfigurationId().endsWith(HST_PAGES_PAGENOTFOUND_BREADCRUMB)) {
                    item.getLink().setNotFound(true);
                }
                if (hstSiteMapItem.getComponentConfigurationIdMappings().size() != 0) {
                    ResolvedSiteMapItem resolvedSiteMapItem = item.getLink().getMount().getHstSiteMapMatcher().match(
                        item.getLink().getPath(), request.getRequestContext().getResolvedMount());
                    if (resolvedSiteMapItem != null &&
                        HST_PAGES_PAGENOTFOUND_BREADCRUMB.equals(resolvedSiteMapItem.getHstComponentConfiguration().getName())) {
                        item.getLink().setNotFound(true);
                    }
                }
            }
        }
    }
}
