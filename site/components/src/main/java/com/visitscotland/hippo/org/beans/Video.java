package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;

@HippoEssentialsGenerated(internalName = "bloat:Video")
@Node(jcrType = "bloat:Video")
public class Video extends HippoCompound {
    public String getType() {
        return "video";
    }

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:transcript")
    public String getTranscript() {
        return getSingleProperty("bloat:transcript");
    }

    @HippoEssentialsGenerated(internalName = "bloat:videoLink")
    public String getVideoLink() {
        return getSingleProperty("bloat:videoLink");
    }

    @HippoEssentialsGenerated(internalName = "bloat:videoOrientation")
    public String getVideoOrientation() {
        return getSingleProperty("bloat:videoOrientation");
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
