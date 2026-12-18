package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:Image")
@Node(jcrType = "bloat:Image")
public class Image extends HippoCompound {
    static final String TYPE = "image";
    static final String IMAGE_LINK_PROPERTY = "bloat:imagelink";

    public String getType() {
        return TYPE;
    }

    @HippoEssentialsGenerated(internalName = "bloat:imagelink")
    public Primary getImagelink() {
        return getLinkedBean(IMAGE_LINK_PROPERTY, Primary.class);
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
