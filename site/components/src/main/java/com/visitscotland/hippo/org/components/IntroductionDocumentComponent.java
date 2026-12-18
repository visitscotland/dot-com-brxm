package com.visitscotland.hippo.org.components;

import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;

@ParametersInfo(
    type = IntroductionDocumentComponentInfo.class
)
public class IntroductionDocumentComponent extends VisitScotlandCommonComponent {

    @Override
    protected String getDocumentPath(HstRequest request) {
        IntroductionDocumentComponentInfo paramInfo = this.getComponentParametersInfo(request);
        return paramInfo.getDocument();
    }
}
