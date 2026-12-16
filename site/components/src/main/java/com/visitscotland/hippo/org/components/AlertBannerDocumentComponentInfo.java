package com.visitscotland.hippo.org.components;


import org.hippoecm.hst.core.parameters.JcrPath;
import org.hippoecm.hst.core.parameters.Parameter;


public interface AlertBannerDocumentComponentInfo {

    @Parameter(name = "document", required = true)
    @JcrPath(isRelative = true, pickerConfiguration = "cms-pickers/documents-only", pickerSelectableNodeTypes = { "bloat:alertBanner" })
    String getDocument();
}
