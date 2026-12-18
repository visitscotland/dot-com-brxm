package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import java.util.List;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:CardList")
@Node(jcrType = "bloat:CardList")
public class CardList extends BaseDocument {

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:body")
    public String getBody() {
        return getSingleProperty("bloat:body");
    }

    @HippoEssentialsGenerated(internalName = "bloat:backgroundColour")
    public String getBackgroundColour() {
        return getSingleProperty("bloat:backgroundColour");
    }

    @HippoEssentialsGenerated(internalName = "bloat:CardItem")
    public List<HippoBean> getCardItems() {
        return getLinkedBeans("bloat:CardItem", HippoBean.class);
    }

}
