package com.visitscotland.brxm.hippobeans;

import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;

import java.util.List;

/** 
 * TODO: Beanwriter: Failed to create getter for node type: hippo:compound
 */
@HippoEssentialsGenerated(internalName = "visitscotland:SeasonalEventLink")
@Node(jcrType = "visitscotland:SeasonalEventLink")
public class SeasonalEventLink extends HippoCompound {
    @HippoEssentialsGenerated(internalName = "visitscotland:location")
    public String getLocation() {
        return getSingleProperty("visitscotland:location");
    }

    @HippoEssentialsGenerated(internalName = "visitscotland:dates")
    public String getDates() {
        return getSingleProperty("visitscotland:dates");
    }

    @HippoEssentialsGenerated(internalName = "visitscotland:tags")
    public String[] getTags() {
        return getMultipleProperty("visitscotland:tags");
    }

    @HippoEssentialsGenerated(internalName = "visitscotland:linkTypes", allowModifications = false)
    public List<HippoBean> getLinkTypes() {
        return getChildBeansByName("visitscotland:linkTypes", HippoBean.class);
    }

    public HippoBean getLinkType() {
        return getOnlyChild(getLinkTypes());
    }

    protected <T> T getOnlyChild(List<T> children) {
        if (children.isEmpty()) {
            return null;
        } else if (children.size() == 1) {
            return children.get(0);
        } else {
            return children.get(0);
        }
    }
}
