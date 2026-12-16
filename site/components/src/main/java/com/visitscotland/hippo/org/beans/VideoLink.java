package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;

@HippoEssentialsGenerated(internalName = "bloat:videoLink")
@Node(jcrType = "bloat:videoLink")
public class VideoLink extends HippoCompound {
    static final String VIDEO_LINK_PROPERTY = "bloat:link";

    @HippoEssentialsGenerated(internalName = "bloat:link")
    public String getLink() {
        return getSingleProperty(VIDEO_LINK_PROPERTY);
    }

    /**
     * For benefit of Freemarker template.
     */
    public String getType() {
        return getClass().getSimpleName();
    }
}
