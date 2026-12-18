package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:bannerModalDocument")
@Node(jcrType = "bloat:bannerModalDocument")
public class BannerModalDocument extends Banner {
    @HippoEssentialsGenerated(internalName = "bloat:privacypolicyurl")
    public HippoBean getPrivacypolicyurl() {
        return getLinkedBean("bloat:privacypolicyurl", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:modalContentBlock", allowModifications = false)
    public List<?> getModalContentBlock() {
        return getChildBeansByName("bloat:modalContentBlock");
    }

    @HippoEssentialsGenerated(internalName = "bloat:imageType")
    public Boolean getImageType() {
        return getSingleProperty("bloat:imageType");
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonStyle")
    public String getButtonStyle() {
        return getSingleProperty("bloat:buttonStyle");
    }
}
