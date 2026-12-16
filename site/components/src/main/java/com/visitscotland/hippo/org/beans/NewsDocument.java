package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.onehippo.forge.beans.RelatedDocsBean;
import java.util.Calendar;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:newsdocument")
@Node(jcrType = "bloat:newsdocument")
public class NewsDocument extends BaseDocument {

    public static final String JCR_TYPE = "bloat:newsdocument";
    public static final String DATE_PROPERTY = "bloat:date";
    public static final String CATEGORIES = "bloat:categories";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:date")
    public Calendar getDate() {
        return getSingleProperty(DATE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:summary")
    public String getSummary() {
        return getSingleProperty("bloat:summary");
    }

    @HippoEssentialsGenerated(internalName = "bloat:regions")
    public String[] getRegions() {
        return getMultipleProperty("bloat:regions");
    }

    @HippoEssentialsGenerated(internalName = "bloat:categories")
    public String[] getCategories() {
        return getMultipleProperty(CATEGORIES);
    }

    @HippoEssentialsGenerated(internalName = "bloat:contact")
    public HippoBean getContact() {
        return getLinkedBean("bloat:contact", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:mainArticleBlocks", allowModifications = false)
    public List<?> getMainArticleBlocks() {
        return getChildBeansByName("bloat:mainArticleBlocks");
    }

    public List<Article> getMainArticleArticles() {
        return getChildBeans("bloat:Article");
    }

    public List<Quote> getMainArticleQuotes() {
        return getChildBeans("bloat:Quote");
    }

    @HippoEssentialsGenerated(internalName = "relateddocs:docs")
    public List<HippoBean> getRelatedDocuments() {
        final RelatedDocsBean documents = getBean("relateddocs:docs");
        return documents.getDocs();
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean("bloat:image", Primary.class);
    }

}
