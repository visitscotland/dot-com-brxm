package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:videoDocument")
@Node(jcrType = "bloat:videoDocument")
public class VideoDocument extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String URL_PROPERTY = "bloat:url";
    static final String TRANSCRIPT_PROPERTY = "bloat:transcript";
    static final String IMAGE_LINK_PROPERTY = "bloat:imageLink";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:url")
    public String getUrl() {
        return getSingleProperty(URL_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:transcript")
    public String getTranscript() {
        return getSingleProperty(TRANSCRIPT_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:imageLink")
    public Primary getImageLink() {
        return getLinkedBean(IMAGE_LINK_PROPERTY, Primary.class);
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
