package com.visitscotland.hippo.org.components;


import com.onehippo.cms7.eforms.hst.api.OnValidationSuccessBehavior;
import com.onehippo.cms7.eforms.hst.beans.FormBean;
import com.onehippo.cms7.eforms.hst.model.Form;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.ObjectWriter;
import org.hippoecm.hst.component.support.forms.FormMap;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.component.HstResponse;
import org.hippoecm.hst.core.request.ComponentConfiguration;

import java.io.IOException;


public class FormDataToJSONBehavior implements OnValidationSuccessBehavior {

    @Override
    public void onValidationSuccess(HstRequest hstRequest, HstResponse hstResponse, ComponentConfiguration componentConfiguration, FormBean formBean, Form form, FormMap formMap) {
        ObjectWriter objectWriter = new ObjectMapper().writer().withDefaultPrettyPrinter();
        String jsonForm = null;
        try {
            jsonForm = objectWriter.writeValueAsString(formBean);
        } catch (IOException e) {
            e.printStackTrace();
        }

        hstRequest.setAttribute("jsonForm", jsonForm);
    }


    @Override
    public boolean isEnabled(FormBean bean) {
        return true;
    }
}
