package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import com.visitscotland.hippo.org.beans.CtaButtonCompound;

@HippoEssentialsGenerated(internalName = "bloat:articleSecondColumnCompound")
@Node(jcrType = "bloat:articleSecondColumnCompound")
public class ArticleSecondColumnCompound extends HippoCompound {
    @HippoEssentialsGenerated(internalName = "bloat:body")
    public HippoHtml getBody() {
        return getHippoHtml("bloat:body");
    }

    @HippoEssentialsGenerated(internalName = "bloat:ctaButton")
    public CtaButtonCompound getCtaButton() {
        return getBean("bloat:ctaButton", CtaButtonCompound.class);
    }
}
