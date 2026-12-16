package com.visitscotland.org.forms;

import com.onehippo.cms7.eforms.hst.components.AutoDetectFormComponent;
import org.hippoecm.hst.core.component.HstComponentException;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.component.HstResponse;
import org.hippoecm.hst.core.parameters.ParametersInfo;

@ParametersInfo(type = VsFormComponentInfo.class)
public class FormPageContentComponent extends AutoDetectFormComponent {

    private final static String NO_INDEX = "noindex";

    @Override
    public void doBeforeRender(HstRequest request, HstResponse response) throws HstComponentException {
        super.doBeforeRender(request, response);

        VsFormComponentInfo paramsInfo = this.getComponentParametersInfo(request);
        request.setModel(NO_INDEX, paramsInfo.getNoIndex());
    }

}
