package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import java.util.Calendar;

@HippoEssentialsGenerated(internalName = "bloat:download")
@Node(jcrType = "bloat:download")
public class Download extends BaseDocument {
    public static final String JCR_TYPE = "bloat:download";
    static final String DATE_PROPERTY = "bloat:date";
    static final String TITLE_PROPERTY = "bloat:title";
    static final String DESCRIPTION_PROPERTY = "bloat:description";
    static final String FILE_PROPERTY = "bloat:file";
    static final String LANGUAGE = "bloat:language";

    @HippoEssentialsGenerated(internalName = "bloat:date")
    public Calendar getDate() {
        return getSingleProperty(DATE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:description")
    public String getDescription() {
        return getSingleProperty(DESCRIPTION_PROPERTY);
    }

    /**
    * When tested with a PDF stored as an asset, this method returned an instance of: org.hippoecm.hst.content.beans.standard.HippoAsset ...which contained an instance of: org.hippoecm.hst.content.beans.standard.HippoResource
    */
    @HippoEssentialsGenerated(internalName = "bloat:file")
    public HippoBean getFile() {
        return getLinkedBean(FILE_PROPERTY, HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:language")
    public String getLanguage() {
        return getSingleProperty(LANGUAGE);
    }

    @HippoEssentialsGenerated(internalName = "bloat:ariaLabel")
    public String getAriaLabel() {
        return getSingleProperty("bloat:ariaLabel");
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }

    @HippoEssentialsGenerated(internalName = "bloat:background")
    public String getBackground() {
        return getSingleProperty("bloat:background");
    }

    @HippoEssentialsGenerated(internalName = "bloat:buttonStyle")
    public String getButtonStyle() {
        return getSingleProperty("bloat:buttonStyle");
    }
}
