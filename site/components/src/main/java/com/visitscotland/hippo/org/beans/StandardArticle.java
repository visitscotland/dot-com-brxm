package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.onehippo.forge.beans.RelatedDocsBean;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:standardarticle")
@Node(jcrType = "bloat:standardarticle")
public class StandardArticle extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String SUMMARY_PROPERTY = "bloat:summary";
    static final String REGIONS_PROPERTY = "bloat:regions";
    static final String CONTACT_PROPERTY = "bloat:contact";
    static final String MAIN_ARTICLE_BLOCKS_PROPERTY = "bloat:mainArticleBlocks";
    static final String RELATED_DOCS_PROPERTY = "relateddocs:docs";
    static final String IMAGE_PROPERTY = "bloat:image";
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

    @HippoEssentialsGenerated(internalName = "bloat:regions")
    public String[] getRegions() {
        return getMultipleProperty(REGIONS_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:contact")
    public HippoBean getContact() {
        return getLinkedBean(CONTACT_PROPERTY, HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean(IMAGE_PROPERTY, Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:mainArticleBlocks", allowModifications = false)
    public List<? extends HippoBean> getMainArticleBlocks() {
        return getChildBeansByName(MAIN_ARTICLE_BLOCKS_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "relateddocs:docs", allowModifications = false)
    public List<HippoBean> getRelatedDocuments() {
        final RelatedDocsBean documents = getBean(RELATED_DOCS_PROPERTY);
        return documents.getDocs();
    }

    @HippoEssentialsGenerated(internalName = "bloat:seoTitle")
    public String getSeoTitle() {
        return getSingleProperty(SEO_TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:seoDescription")
    public String getSeoDescription() {
        return getSingleProperty(SEO_DESCRIPTION_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:theme")
    public String getTheme() {
        return getSingleProperty("bloat:theme");
    }

    @HippoEssentialsGenerated(internalName = "bloat:showReadTime")
    public Boolean getShowReadTime() {
        return getSingleProperty("bloat:showReadTime");
    }

    @HippoEssentialsGenerated(internalName = "bloat:showSummary")
    public Boolean getShowSummary() {
        return getSingleProperty("bloat:showSummary");
    }

    @HippoEssentialsGenerated(internalName = "bloat:pageHeadingStyle")
    public String getPageHeadingStyle() {
        return getSingleProperty("bloat:pageHeadingStyle");
    }
}
