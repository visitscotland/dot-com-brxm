package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoHtml;

@HippoEssentialsGenerated(internalName = "bloat:UGC")
@Node(jcrType = "bloat:UGC")
public class UGC extends BaseDocument {
    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:introduction")
    public HippoHtml getIntroduction() {
        return getHippoHtml("bloat:introduction");
    }

    @HippoEssentialsGenerated(internalName = "bloat:storystreamAppId")
    public String getStorystreamAppId() {
        return getSingleProperty("bloat:storystreamAppId");
    }

    @HippoEssentialsGenerated(internalName = "bloat:background")
    public String getBackground() {
        return getSingleProperty("bloat:background");
    }

    @HippoEssentialsGenerated(internalName = "bloat:storystreamWrapperId")
    public String getStorystreamWrapperId() {
        return getSingleProperty("bloat:storystreamWrapperId");
    }
}
