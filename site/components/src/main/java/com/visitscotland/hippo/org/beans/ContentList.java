package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:contentList")
@Node(jcrType = "bloat:contentList")
public class ContentList extends BaseDocument {
    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    static final String CONTENT_LIST_BLOCKS_PROPERTY = "bloat:contentListBlocks";

    @HippoEssentialsGenerated(internalName = "bloat:contentListBlocks", allowModifications = false)
    public List<ContentListCompound> getContentListBlocks() {
        return getChildBeansByName(CONTENT_LIST_BLOCKS_PROPERTY);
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
