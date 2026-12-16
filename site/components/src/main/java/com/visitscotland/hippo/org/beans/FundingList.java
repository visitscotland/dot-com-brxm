package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;

@HippoEssentialsGenerated(internalName = "bloat:FundingList")
@Node(jcrType = "bloat:FundingList")
public class FundingList extends BaseDocument {
    @HippoEssentialsGenerated(internalName = "bloat:folder")
    public HippoBean getFolder() {
        return getLinkedBean("bloat:folder", HippoBean.class);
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
