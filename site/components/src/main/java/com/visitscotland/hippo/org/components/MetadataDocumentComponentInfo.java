package com.visitscotland.hippo.org.components;


import org.hippoecm.hst.core.parameters.JcrPath;
import org.hippoecm.hst.core.parameters.Parameter;

public interface MetadataDocumentComponentInfo{

    @Parameter(name = "document", required = true)
    @JcrPath(isRelative = true, pickerConfiguration = "cms-pickers/documents-only", pickerSelectableNodeTypes = { "bloat:metadata" })
    String getDocument();
}
