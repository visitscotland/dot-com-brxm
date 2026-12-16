package com.visitscotland.hippo.org.components;

import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;

@ParametersInfo(
    type = StepByStepDocumentComponentInfo.class
)
public class StepByStepDocumentComponent extends VisitScotlandCommonComponent {

    protected String getDocumentPath(HstRequest request) {
        StepByStepDocumentComponentInfo paramInfo = this.getComponentParametersInfo(request);
        return paramInfo.getDocument();
    }
}
