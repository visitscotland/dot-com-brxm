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

public class BregBehavior implements DoBeforeRenderBehavior {

    private static Logger log = LoggerFactory.getLogger(BregBehavior.class);

    public BregBehavior() {
    }

    @Override
    public void doBeforeRender(HstRequest hstRequest, HstResponse hstResponse, ComponentConfiguration componentConfiguration, FormBean formBean, Form form, FormMap formMap) {
        String category = (String)formBean.getSingleProperty("eforms:bregcategory", (Object) null);
        String successUrl = (String)formBean.getSingleProperty("eforms:bregsuccessurl", (Object) null);
        String activityDescription = (String)formBean.getSingleProperty("eforms:activitydescription", (Object) null);
        String activitySource = (String)formBean.getSingleProperty("eforms:activitysource", (Object) null);
        String consentMessage = (String) formBean.getSingleProperty("eforms:consentmessage", (Object) null);
        String consents = buildConsents(category, consentMessage);
        hstRequest.setAttribute("bregCategory", category);
        hstRequest.setAttribute("bregSuccessUrl", successUrl);
        hstRequest.setAttribute("bregActivityDescription", activityDescription);
        hstRequest.setAttribute("bregActivitySource", activitySource);
        hstRequest.setAttribute("consents", consents);
    }

    private String buildConsents(String category, String consentCategory) {
        return category + "," + consentCategory;
    }

}
