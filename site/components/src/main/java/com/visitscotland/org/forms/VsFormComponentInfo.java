package com.visitscotland.org.forms;

import com.onehippo.cms7.eforms.hst.components.info.AutoDetectFormComponentInfo;
import org.hippoecm.hst.core.parameters.JcrPath;
import org.hippoecm.hst.core.parameters.Parameter;

public interface VsFormComponentInfo extends AutoDetectFormComponentInfo {

    @Parameter(
        name = "form",
        required = true
    )
    @JcrPath(
        pickerSelectableNodeTypes = {"eforms:form"}
    )
    String getForm();

    @Parameter(
        name = "vs-noindex"
    )
    Boolean getNoIndex();
}
