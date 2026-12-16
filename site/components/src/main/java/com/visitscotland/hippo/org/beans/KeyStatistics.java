package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:keyStatistics")
@Node(jcrType = "bloat:keyStatistics")
public class KeyStatistics extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String NOTES_PROPERTY = "bloat:notes";
    static final String KEY_STATISTICS_CONTENT_PROPERTY = "bloat:Key Statistics Content";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:notes")
    public String getNotes() {
        return getSingleProperty(NOTES_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:Key Statistics Content", allowModifications = false)
    public List<StepByStepCompound> getKeyStatisticsContent() {
        return getChildBeansByName(KEY_STATISTICS_CONTENT_PROPERTY);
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
