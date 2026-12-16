package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:bannerdocument")
@Node(jcrType = "bloat:bannerdocument")
public class Banner extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String CONTENT_PROPERTY = "bloat:content";
    static final String SUB_HEADING_PROPERTY = "bloat:subheading";
    static final String BUTTON_PRIMARY_TEXT_PROPERTY = "bloat:buttonprimarytext";
    static final String BUTTON_PRIMARY_LINK_EXTERNAL_PROPERTY = "bloat:buttonprimarylinkexternal";
    static final String BUTTON_SECONDARY_TEXT_PROPERTY = "bloat:buttonsecondarytext";
    static final String BUTTON_SECONDARY_LINK_EXTERNAL_PROPERTY = "bloat:buttonsecondarylinkexternal";
    static final String BUTTON_PRIMARY_LINK_PROPERTY = "bloat:buttonprimarylink";
    static final String BUTTON_SECONDARY_LINK_PROPERTY = "bloat:buttonsecondarylink";
    static final String IMAGE_PROPERTY = "bloat:image";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:content")
    public HippoHtml getContent() {
        return getHippoHtml(CONTENT_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:subheading")
    public String getSubheading() {
        return getSingleProperty(SUB_HEADING_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonprimarytext")
    public String getButtonprimarytext() {
        return getSingleProperty(BUTTON_PRIMARY_TEXT_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonprimarylinkexternal")
    public String getButtonprimarylinkexternal() {
        return getSingleProperty(BUTTON_PRIMARY_LINK_EXTERNAL_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonsecondarytext")
    public String getButtonsecondarytext() {
        return getSingleProperty(BUTTON_SECONDARY_TEXT_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonsecondarylinkexternal")
    public String getButtonsecondarylinkexternal() {
        return getSingleProperty(BUTTON_SECONDARY_LINK_EXTERNAL_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonprimarylink")
    public HippoBean getButtonprimarylink() {
        return getLinkedBean(BUTTON_PRIMARY_LINK_PROPERTY, HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonsecondarylink")
    public HippoBean getButtonsecondarylink() {
        return getLinkedBean(BUTTON_SECONDARY_LINK_PROPERTY, HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean(IMAGE_PROPERTY, Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:theme")
    public String getTheme() {
        return getSingleProperty("bloat:theme");
    }

    @HippoEssentialsGenerated(internalName = "bloat:alignimage")
    public String getAlignimage() {
        return getSingleProperty("bloat:alignimage");
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonPrimaryAriaLabel")
    public String getButtonPrimaryAriaLabel() {
        return getSingleProperty("bloat:buttonPrimaryAriaLabel");
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonSecondaryAriaLabel")
    public String getButtonSecondaryAriaLabel() {
        return getSingleProperty("bloat:buttonSecondaryAriaLabel");
    }

    @HippoEssentialsGenerated(internalName = "bloat:imageType")
    public Boolean getImageType() {
        return getSingleProperty("bloat:imageType");
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonPrimaryStyle")
    public String getButtonPrimaryStyle() {
        return getSingleProperty("bloat:buttonPrimaryStyle");
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonSecondaryStyle")
    public String getButtonSecondaryStyle() {
        return getSingleProperty("bloat:buttonSecondaryStyle");
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }
}
