package com.visitscotland.org.model;

import com.onehippo.cms7.eforms.hst.beans.FormBean;
import com.visitscotland.hippo.org.beans.ContentForm;

public class ContentFormModule extends BaseModule<ContentForm> {

    private FormBean formBean;

    public FormBean getForm() {
        return formBean;
    }

}
