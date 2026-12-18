package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import com.visitscotland.hippo.org.beans.CtaButtonCompound;
import com.visitscotland.hippo.org.beans.ArticleSecondColumnCompound;

@HippoEssentialsGenerated(internalName = "bloat:Article")
@Node(jcrType = "bloat:Article")
public class Article extends HippoCompound {
    static final String TYPE = "article";
    static final String HEADING_PROPERTY = "bloat:heading";
    static final String BODY_PROPERTY = "bloat:body";

    public String getType() {
        return TYPE;
    }

    @HippoEssentialsGenerated(internalName = "bloat:heading")
    public String getHeading() {
        return getSingleProperty(HEADING_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:body")
    public HippoHtml getBody() {
        return getHippoHtml(BODY_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }

    @HippoEssentialsGenerated(internalName = "bloat:ctaButton")
    public CtaButtonCompound getCtaButton() {
        return getBean("bloat:ctaButton", CtaButtonCompound.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:secondColumn")
    public ArticleSecondColumnCompound getSecondColumn() {
        return getBean("bloat:secondColumn", ArticleSecondColumnCompound.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:background")
    public String getBackground() {
        return getSingleProperty("bloat:background");
    }
}
