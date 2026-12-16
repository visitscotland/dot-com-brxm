package com.visitscotland.hippo.org.components;

import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;
@ParametersInfo(
    type = NavigationGridDocumentComponentInfo.class
)
public class NavigationGridDocumentComponent extends VisitScotlandCommonComponent {

    @Override
    protected String getDocumentPath(HstRequest request) {
        NavigationGridDocumentComponentInfo paramInfo = this.getComponentParametersInfo(request);
        return paramInfo.getDocument();
    }
}
