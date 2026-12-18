package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:newsletter")
@Node(jcrType = "bloat:newsletter")
public class Newsletter extends BaseDocument {

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:description")
    public String getDescription() {
        return getSingleProperty("bloat:description");
    }

    @HippoEssentialsGenerated(internalName = "bloat:url")
    public String getUrl() {
        return getSingleProperty("bloat:url");
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean("bloat:image", Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:linkAriaLabel")
    public String getLinkAriaLabel() {
        return getSingleProperty("bloat:linkAriaLabel");
    }

}
