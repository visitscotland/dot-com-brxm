package com.visitscotland.hippo.org.components;

import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;

@ParametersInfo(
    type = GalleryDocumentComponentInfo.class
)
public class GalleryDocumentComponent extends VisitScotlandCommonComponent {
    protected String getDocumentPath(HstRequest request) {
        GalleryDocumentComponentInfo paramInfo = this.getComponentParametersInfo(request);
        return paramInfo.getDocument();
    }
}
