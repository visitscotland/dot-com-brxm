package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.hippoecm.hst.content.beans.standard.HippoHtml;

import java.util.List;


@HippoEssentialsGenerated(internalName = "bloat:timelineEntryCompound")
@Node(jcrType = "bloat:timelineEntryCompound")
public class TimelineEntryCompound extends HippoCompound {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String CONTENT_PROPERTY = "bloat:content";
    static final String MEDIA_PROPERTY = "bloat:Media";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:content")
    public HippoHtml getContent() {
        return getHippoHtml(CONTENT_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:Media", allowModifications = false)
    public List<?> getMediaBlocks() {
        return getChildBeansByName(MEDIA_PROPERTY);
    }

    /**
     * For benefit of Freemarker template.
     */
    public String getType() {
        return getClass().getSimpleName();
    }
}
