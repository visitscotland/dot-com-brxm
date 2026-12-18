package com.visitscotland.hippo.org.beans;


import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;


@HippoEssentialsGenerated(internalName = "bloat:externalLinkCompound")
@Node(jcrType = "bloat:externalLinkCompound")
public class ExternalLinkCompound extends HippoCompound {

    //These constants are provided for benefit of unit tests
    static final String TITLE_PROPERTY = "bloat:title";
    static final String URL_PROPERTY = "bloat:url";
    static final String DISPLAY_URL_PROPERTY = "bloat:displayUrl";
    static final String DESCRIPTION_PROPERTY = "bloat:description";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }


    @HippoEssentialsGenerated(internalName = "bloat:url")
    public String getUrl() {
        return getSingleProperty(URL_PROPERTY);
    }


    @HippoEssentialsGenerated(internalName = "bloat:displayUrl")
    public String getDisplayUrl() {
        return getSingleProperty(DISPLAY_URL_PROPERTY);
    }


    @HippoEssentialsGenerated(internalName = "bloat:description")
    public String getDescription() {
        return getSingleProperty(DESCRIPTION_PROPERTY);
    }


    /**
     * Provided for template.
     */
    public String getType() {
        return getClass().getSimpleName();
    }
}
