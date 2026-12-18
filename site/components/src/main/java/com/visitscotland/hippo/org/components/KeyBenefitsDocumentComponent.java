package com.visitscotland.hippo.org.components;

import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;

@ParametersInfo(
    type = KeyBenefitsDocumentComponentInfo.class
)
public class KeyBenefitsDocumentComponent extends VisitScotlandCommonComponent {

    protected String getDocumentPath(HstRequest request) {
        KeyBenefitsDocumentComponentInfo paramInfo = this.getComponentParametersInfo(request);
        return paramInfo.getDocument();
    }
}
