package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.hippoecm.hst.content.beans.standard.HippoBean;

@HippoEssentialsGenerated(internalName = "bloat:navigationCardCompound")
@Node(jcrType = "bloat:navigationCardCompound")
public class NavigationCardCompound extends HippoCompound {
    static final String TYPE = "navigationCardCompound";

    public String getType() {
        return TYPE;
    }

    @HippoEssentialsGenerated(internalName = "bloat:cardsize")
    public String getCardsize() {
        return getSingleProperty("bloat:cardsize");
    }

    @HippoEssentialsGenerated(internalName = "bloat:article")
    public HippoBean getArticle() {
        return getLinkedBean("bloat:article", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:articleReadTime")
    public Long getArticleReadTime() {
        return getSingleProperty("bloat:articleReadTime");
    }
}
