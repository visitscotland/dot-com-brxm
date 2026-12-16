package com.visitscotland.hippo.org.components;


import com.onehippo.cms7.eforms.hst.api.DoBeforeRenderBehavior;
import com.onehippo.cms7.eforms.hst.beans.FormBean;
import com.onehippo.cms7.eforms.hst.model.Form;
import org.hippoecm.hst.component.support.forms.FormMap;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.component.HstResponse;
import org.hippoecm.hst.core.request.ComponentConfiguration;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;


public class FormActionURLBehavior implements DoBeforeRenderBehavior {

    private static Logger log = LoggerFactory.getLogger(FormActionURLBehavior.class);

    public FormActionURLBehavior() {
    }

    @Override
    public void doBeforeRender(HstRequest hstRequest, HstResponse hstResponse, ComponentConfiguration componentConfiguration, FormBean formBean, Form form, FormMap formMap) {
        String actionUrl = (String)formBean.getSingleProperty("eforms:customactionurl", (Object)null);
        hstRequest.setAttribute("customActionUrl", actionUrl);
    }
}
