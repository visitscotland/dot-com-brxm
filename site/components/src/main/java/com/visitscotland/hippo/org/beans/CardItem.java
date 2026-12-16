package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:CardItem")
@Node(jcrType = "bloat:CardItem")
public class CardItem extends BaseDocument {

    @HippoEssentialsGenerated(internalName = "bloat:icon")
    public Primary getIcon() {
        return getLinkedBean("bloat:icon", Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:body")
    public HippoHtml getBody() {
        return getHippoHtml("bloat:body");
    }

}
