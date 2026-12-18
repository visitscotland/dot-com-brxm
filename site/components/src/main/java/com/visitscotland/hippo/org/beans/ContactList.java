package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;

@HippoEssentialsGenerated(internalName = "bloat:ContactList")
@Node(jcrType = "bloat:ContactList")
public class ContactList extends BaseDocument {
    @HippoEssentialsGenerated(internalName = "bloat:contactsFolder")
    public HippoBean getContactsFolder() {
        return getLinkedBean("bloat:contactsFolder", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:background")
    public String getBackground() {
        return getSingleProperty("bloat:background");
    }
}
