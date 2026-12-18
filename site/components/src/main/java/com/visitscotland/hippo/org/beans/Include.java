package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.hippoecm.hst.content.beans.standard.HippoBean;

@HippoEssentialsGenerated(internalName = "bloat:Include")
@Node(jcrType = "bloat:Include")
public class Include extends HippoCompound {

    //These constants are provided for benefit of unit tests
    static final String TYPE = "include";
    static final String DOCUMENT_PROPERTY = "bloat:document";

    public String getType(){
        return TYPE;
    }

    @HippoEssentialsGenerated(internalName = "bloat:document")
    public HippoBean getDocument() {
        return getLinkedBean(DOCUMENT_PROPERTY, HippoBean.class);
    }
}
