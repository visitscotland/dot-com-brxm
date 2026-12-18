package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.content.beans.standard.HippoHtml;

@HippoEssentialsGenerated(internalName = "bloat:introduction")
@Node(jcrType = "bloat:introduction")
public class Introduction extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String SUBTITLE_PROPERTY = "bloat:subtitle";
    static final String INTRODUCTION_PROPERTY = "bloat:introduction";
    static final String IMAGE_1_PROPERTY = "bloat:image1";
    static final String IMAGE_2_PROPERTY = "bloat:image2";
    static final String LINK_PROPERTY = "bloat:link";
    static final String BODY_PROPERTY = "bloat:body";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:subtitle")
    public String getSubtitle() {
        return getSingleProperty(SUBTITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:introduction")
    public String getIntroduction() {
        return getSingleProperty(INTRODUCTION_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:image1")
    public Primary getImage1() {
        return getLinkedBean(IMAGE_1_PROPERTY, Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:image2")
    public Primary getImage2() {
        return getLinkedBean(IMAGE_2_PROPERTY, Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:link")
    public HippoBean getLink() {
        return getLinkedBean(LINK_PROPERTY, HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:body")
    public HippoHtml getBody() {
        return getHippoHtml(BODY_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:ariaLabel")
    public String getAriaLabel() {
        return getSingleProperty("bloat:ariaLabel");
    }

    @HippoEssentialsGenerated(internalName = "bloat:imageType")
    public Boolean getImageType() {
        return getSingleProperty("bloat:imageType");
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }

    @HippoEssentialsGenerated(internalName = "bloat:linkStyle")
    public String getLinkStyle() {
        return getSingleProperty("bloat:linkStyle");
    }
}
