package com.visitscotland.hippo.org.beans;


import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;


@HippoEssentialsGenerated(internalName = "bloat:metadata")
@Node(jcrType = "bloat:metadata")
public class Metadata extends BaseDocument {

    //These itmes for benefit of unit tests
    static final String TITLE_PROPERTY = "bloat:title";
    static final String SUMMARY_PROPERTY = "bloat:summary";
    static final String IMAGE_PROPERTY = "bloat:image";


    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }


    @HippoEssentialsGenerated(internalName = "bloat:summary")
    public String getSummary() {
        return getSingleProperty(SUMMARY_PROPERTY);
    }


    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean(IMAGE_PROPERTY, Primary.class);
    }
}
