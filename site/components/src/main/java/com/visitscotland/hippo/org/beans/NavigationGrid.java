package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:navigationGrid")
@Node(jcrType = "bloat:navigationGrid")
public class NavigationGrid extends BaseDocument {
    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:introduction")
    public String getIntroduction() {
        return getSingleProperty("bloat:introduction");
    }

    @HippoEssentialsGenerated(internalName = "bloat:cardsContentBlock", allowModifications = false)
    public List<?> getCardsContentBlock() {
        return getChildBeansByName("bloat:cardsContentBlock");
    }

    @HippoEssentialsGenerated(internalName = "bloat:background")
    public String getBackground() {
        return getSingleProperty("bloat:background");
    }
}
