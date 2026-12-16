package com.visitscotland.hippo.org.components;

import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.component.HstResponse;
import org.onehippo.cms7.essentials.components.CommonComponent;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public abstract class VisitScotlandCommonComponent extends CommonComponent {
    private static Logger log = LoggerFactory.getLogger(VisitScotlandCommonComponent.class);

    public void doBeforeRender(HstRequest request, HstResponse response) {
        super.doBeforeRender(request, response);
        Object paramInfo = this.getComponentParametersInfo(request);
        String documentPath = getDocumentPath(request);
        log.debug("Calling setContentBeanForPath for document path: [{}]", documentPath);
        this.setContentBeanForPath(documentPath, request, response);
        request.setAttribute("cparam", paramInfo);
    }

    protected abstract String getDocumentPath(HstRequest request);
}

