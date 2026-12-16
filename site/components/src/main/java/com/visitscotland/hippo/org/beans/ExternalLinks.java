package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:externalLinks")
@Node(jcrType = "bloat:externalLinks")
public class ExternalLinks extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String INTRODUCTION_PROPERTY = "bloat:introduction";
    static final String EXTERNAL_LINK_BLOCKS_PROPERTY = "bloat:externalLinkBlocks";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:introduction")
    public String getIntroduction() {
        return getSingleProperty(INTRODUCTION_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:externalLinkBlocks", allowModifications = false)
    public List<ExternalLinkCompound> getExternalLinkBlocks() {
        return getChildBeansByName(EXTERNAL_LINK_BLOCKS_PROPERTY);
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
