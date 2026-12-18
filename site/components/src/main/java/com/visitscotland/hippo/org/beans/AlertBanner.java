package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;

@HippoEssentialsGenerated(internalName = "bloat:alertBanner")
@Node(jcrType = "bloat:alertBanner")
public class AlertBanner extends BaseDocument {
    @HippoEssentialsGenerated(internalName = "bloat:bannerText")
    public String getBannerText() {
        return getSingleProperty("bloat:bannerText");
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonText")
    public String getButtonText() {
        return getSingleProperty("bloat:buttonText");
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonLink")
    public HippoBean getButtonLink() {
        return getLinkedBean("bloat:buttonLink", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:externalLink")
    public String getExternalLink() {
        return getSingleProperty("bloat:externalLink");
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonAriaLabel")
    public String getButtonAriaLabel() {
        return getSingleProperty("bloat:buttonAriaLabel");
    }

    @HippoEssentialsGenerated(internalName = "bloat:siteWideBanner")
    public Boolean getSiteWideBanner() {
        return getSingleProperty("bloat:siteWideBanner");
    }

    @HippoEssentialsGenerated(internalName = "bloat:backgroundColor")
    public String getBackgroundColor() {
        return getSingleProperty("bloat:backgroundColor");
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }

}
