package com.visitscotland.hippo.org.components;

import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;

@ParametersInfo(
    type = VideoDocumentComponentInfo.class
)
public class VideoDocumentComponent extends VisitScotlandCommonComponent {

    protected String getDocumentPath(HstRequest request) {
        VideoDocumentComponentInfo paramInfo = this.getComponentParametersInfo(request);
        return paramInfo.getDocument();
    }
}
