package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import com.visitscotland.hippo.org.beans.imagesets.Primary;

import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:timelineDecade")
@Node(jcrType = "bloat:timelineDecade")
public class TimelineDecade extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String IMAGE_PROPERTY = "bloat:image";
    static final String TIMELINE_ENTRY_PROPERTY = "bloat:Timeline Entry";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean(IMAGE_PROPERTY, Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:Timeline Entry", allowModifications = false)
    public List<TimelineEntryCompound> getTimelineEntryBlocks() {
        return getChildBeansByName(TIMELINE_ENTRY_PROPERTY);
    }
}
