package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:simpleContent")
@Node(jcrType = "bloat:simpleContent")
public class SimpleContent extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String BODY_PROPERTY = "bloat:body";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:body")
    public HippoHtml getBody() {
        return getHippoHtml(BODY_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }
}
