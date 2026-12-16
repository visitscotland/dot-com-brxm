package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.hippoecm.hst.content.beans.standard.HippoBean;

@HippoEssentialsGenerated(internalName = "bloat:ctaButtonCompound")
@Node(jcrType = "bloat:ctaButtonCompound")
public class CtaButtonCompound extends HippoCompound {
    @HippoEssentialsGenerated(internalName = "bloat:ctaButtonText")
    public String getCtaButtonText() {
        return getSingleProperty("bloat:ctaButtonText");
    }

    @HippoEssentialsGenerated(internalName = "bloat:ctaButtonExternalLink")
    public String getCtaButtonExternalLink() {
        return getSingleProperty("bloat:ctaButtonExternalLink");
    }

    @HippoEssentialsGenerated(internalName = "bloat:ctaButtonAriaLabel")
    public String getCtaButtonAriaLabel() {
        return getSingleProperty("bloat:ctaButtonAriaLabel");
    }

    @HippoEssentialsGenerated(internalName = "bloat:ctaButtonStyle")
    public String getCtaButtonStyle() {
        return getSingleProperty("bloat:ctaButtonStyle");
    }

    @HippoEssentialsGenerated(internalName = "bloat:ctaButtonInternalLink")
    public HippoBean getCtaButtonInternalLink() {
        return getLinkedBean("bloat:ctaButtonInternalLink", HippoBean.class);
    }
}
