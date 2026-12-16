package com.visitscotland.hippo.org.components;

import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;
@ParametersInfo(
    type = MetadataDocumentComponentInfo.class
)
public class MetadataDocumentComponent extends VisitScotlandCommonComponent {

    @Override
    protected String getDocumentPath(HstRequest request) {
        MetadataDocumentComponentInfo paramInfo = this.getComponentParametersInfo(request);
        return paramInfo.getDocument();
    }
}
