package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;

@HippoEssentialsGenerated(internalName = "bloat:anchorLinkList")
@Node(jcrType = "bloat:anchorLinkList")
public class AnchorLinkList extends HippoCompound {
    @HippoEssentialsGenerated(internalName = "bloat:linkText")
    public String getLinkText() {
        return getSingleProperty("bloat:linkText");
    }

    @HippoEssentialsGenerated(internalName = "bloat:linkAnchorId")
    public String getLinkAnchorId() {
        return getSingleProperty("bloat:linkAnchorId");
    }
}
