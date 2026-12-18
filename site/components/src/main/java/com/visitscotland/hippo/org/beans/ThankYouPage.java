package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.onehippo.forge.beans.RelatedDocsBean;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:thankYouPage")
@Node(jcrType = "bloat:thankYouPage")
public class ThankYouPage extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String MAIN_ARTICLE_BLOCKS_PROPERTY = "bloat:Main Article";
    static final String RELATED_DOCS_PROPERTY = "relateddocs:docs";
    static final String IMAGE_PROPERTY = "bloat:image";
    static final String SEO_TITLE_PROPERTY = "bloat:seoTitle";
    static final String SEO_DESCRIPTION_PROPERTY = "bloat:seoDescription";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean(IMAGE_PROPERTY, Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:Main Article", allowModifications = false)
    public List<?> getMainArticleBlocks() {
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

}
