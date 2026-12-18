package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;

@HippoEssentialsGenerated(internalName = "bloat:IndustryEventsList")
@Node(jcrType = "bloat:IndustryEventsList")
public class IndustryEventsList extends BaseDocument {
    @HippoEssentialsGenerated(internalName = "bloat:pageSize")
    public Long getPageSize() {
        return getSingleProperty("bloat:pageSize");
    }

    @HippoEssentialsGenerated(internalName = "bloat:travelTrade")
    public Boolean getTravelTrade() {
        return getSingleProperty("bloat:travelTrade");
    }

    @HippoEssentialsGenerated(internalName = "bloat:hidePastEvents")
    public Boolean getHidePastEvents() {
        return getSingleProperty("bloat:hidePastEvents");
    }

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }
}
