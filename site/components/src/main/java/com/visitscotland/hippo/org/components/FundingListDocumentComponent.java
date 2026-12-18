package com.visitscotland.hippo.org.components;

import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;
@ParametersInfo(
    type = FundingListDocumentComponentInfo.class
)
public class FundingListDocumentComponent extends VisitScotlandCommonComponent {

    @Override
    protected String getDocumentPath(HstRequest request) {
        FundingListDocumentComponentInfo paramInfo = this.getComponentParametersInfo(request);
        return paramInfo.getDocumentTypes();
    }
}
