package com.visitscotland.hippo.org.components;


import com.visitscotland.org.util.VSBreadcrumbProvider;
import org.hippoecm.hst.component.support.bean.BaseHstComponent;
import org.hippoecm.hst.core.component.HstComponentException;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.component.HstResponse;
import org.onehippo.forge.breadcrumb.components.BreadcrumbProvider;


/**
 * Standard HST Breadcrumb component.
 */
public class BreadcrumbComponent extends BaseHstComponent {

    private final VSBreadcrumbProvider breadcrumbProvider;

    public BreadcrumbComponent() {
        breadcrumbProvider = new VSBreadcrumbProvider(this);
    }

    @Override
    public void doBeforeRender(final HstRequest request, final HstResponse response) throws HstComponentException {
        super.doBeforeRender(request, response);
        if (breadcrumbProvider.getBreadcrumb(request) != null) {
            request.setAttribute(BreadcrumbProvider.ATTRIBUTE_NAME, breadcrumbProvider.getBreadcrumb(request));
        }
    }
}
