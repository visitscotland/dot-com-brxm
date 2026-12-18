package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;

@HippoEssentialsGenerated(internalName = "bloat:EventsList")
@Node(jcrType = "bloat:EventsList")
public class EventsList extends BaseDocument {
    @HippoEssentialsGenerated(internalName = "bloat:pageSize")
    public Long getPageSize() {
        return getSingleProperty("bloat:pageSize");
    }
}
