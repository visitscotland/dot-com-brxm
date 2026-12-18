package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import java.util.List;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.onehippo.forge.beans.RelatedDocsBean;

@HippoEssentialsGenerated(internalName = "bloat:timeline")
@Node(jcrType = "bloat:timeline")
public class Timeline extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String SUMMARY_PROPERTY = "bloat:summary";
    static final String IMAGE_PROPERTY = "bloat:image";
    static final String TIMELINE_DECADE_PROPERTY = "bloat:Timeline Decade";
    static final String SEO_TITLE_PROPERTY = "bloat:seoTitle";
    static final String SEO_DESCRIPTION_PROPERTY = "bloat:seoDescription";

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
        return getLinkedBean("bloat:image", Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:Timeline Decade", allowModifications = false)
    public List<?> getTimelineDecadeBlocks() {
        return getChildBeansByName(TIMELINE_DECADE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:download")
    public HippoBean getDownload() {
        return getLinkedBean("bloat:download", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "relateddocs:docs")
    public List<HippoBean> getRelatedDocuments() {
        final RelatedDocsBean documents = getBean("relateddocs:docs");
        return documents.getDocs();
    }
}
