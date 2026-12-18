package com.visitscotland.hippo.org.components;

import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;
@ParametersInfo(
    type = AccordionGroupDocumentComponentInfo.class
)
public class AccordionGroupDocumentComponent extends VisitScotlandCommonComponent {

    @Override
    protected String getDocumentPath(HstRequest request) {
        AccordionGroupDocumentComponentInfo paramInfo = this.getComponentParametersInfo(request);
        return paramInfo.getDocument();
    }
}
