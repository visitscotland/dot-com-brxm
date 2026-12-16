package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import com.visitscotland.hippo.org.beans.Include;

@HippoEssentialsGenerated(internalName = "bloat:twoColumnArticle")
@Node(jcrType = "bloat:twoColumnArticle")
public class TwoColumnArticle extends StandardArticle {
    @HippoEssentialsGenerated(internalName = "bloat:includeDocument")
    public Include getEnglishArticle() {
        return getBean("bloat:includeDocument", Include.class);
    }
}
