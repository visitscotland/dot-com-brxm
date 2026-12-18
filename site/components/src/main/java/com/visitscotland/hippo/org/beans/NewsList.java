package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;

@HippoEssentialsGenerated(internalName = "bloat:NewsList")
@Node(jcrType = "bloat:NewsList")
public class NewsList extends BaseDocument {
    @HippoEssentialsGenerated(internalName = "bloat:category")
    public String getCategory() {
        return getSingleProperty("bloat:category");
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
