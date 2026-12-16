package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:chartCompound")
@Node(jcrType = "bloat:chartCompound")
public class ChartCompound extends HippoCompound {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String DESCRIPTION_PROPERTY = "bloat:description";
    static final String CSV_PROPERTY = "bloat:csv";
    static final String SCALEPREFIX_PROPERTY = "bloat:scaleprefix";
    static final String SCALESUFFIX_PROPERTY = "bloat:scalesuffix";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:csv")
    public HippoBean getCsv() {
        return getLinkedBean(CSV_PROPERTY, HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:scaleprefix")
    public String getScaleprefix() {
        return getSingleProperty(SCALEPREFIX_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:scalesuffix")
    public String getScalesuffix() {
        return getSingleProperty(SCALESUFFIX_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:description")
    public String getDescription() {
        return getSingleProperty(DESCRIPTION_PROPERTY);
    }
}
