package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;

@HippoEssentialsGenerated(internalName = "bloat:DevDocument")
@Node(jcrType = "bloat:DevDocument")
public class DevDocument extends BaseDocument {
    static final String LAYOUT_PROPERTY = "bloat:layout";
    static final String TYPE_PROPERTY = "bloat:type";
    static final String HEADING_PROPERTY = "bloat:heading";
    static final String DESCRIPTION_PROPERTY = "bloat:description";
    static final String HTML_PROPERTY = "bloat:html";

    @HippoEssentialsGenerated(internalName = "bloat:heading")
    public String getHeading() {
        return getSingleProperty(HEADING_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:description")
    public String getDescription() {
        return getSingleProperty(DESCRIPTION_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:html")
    public String getHtml() {
        return getSingleProperty(HTML_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:layout")
    public String getLayout() {
        return getSingleProperty(LAYOUT_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:type")
    public String getType() {
        return getSingleProperty(TYPE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }
}
