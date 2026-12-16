package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;

@HippoEssentialsGenerated(internalName = "bloat:BannerSplitblock")
@Node(jcrType = "bloat:BannerSplitblock")
public class BannerSplitblock extends Banner {
    @HippoEssentialsGenerated(internalName = "bloat:prefix")
    public String getPrefix() {
        return getSingleProperty("bloat:prefix");
    }
}
