package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:chart")
@Node(jcrType = "bloat:chart")
public class Chart extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String TYPE_PROPERTY = "bloat:type";
    static final String DESCRIPTION_PROPERTY = "bloat:description";
    static final String CHART_BLOCKS_PROPERTY = "bloat:chartBlocks";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:type")
    public String getType() {
        return getSingleProperty(TYPE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:description")
    public String getDescription() {
        return getSingleProperty(DESCRIPTION_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:chartBlocks", allowModifications = false)
    public List<ChartCompound> getChartBlocks() {
        return getChildBeansByName(CHART_BLOCKS_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }
}
