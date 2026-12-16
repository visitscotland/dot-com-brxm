package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:Quote")
@Node(jcrType = "bloat:Quote")
public class Quote extends HippoCompound {
    static final String TYPE = "quote";
    static final String QUOTE_PROPERTY = "bloat:quote";
    static final String CITE_PROPERTY = "bloat:cite";

    public String getType() {
        return "quote";
    }

    @HippoEssentialsGenerated(internalName = "bloat:quote")
    public String getQuote() {
        return getSingleProperty(QUOTE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:cite")
    public String getCite() {
        return getSingleProperty(CITE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }

    @HippoEssentialsGenerated(internalName = "bloat:background")
    public String getBackground() {
        return getSingleProperty("bloat:background");
    }
}
