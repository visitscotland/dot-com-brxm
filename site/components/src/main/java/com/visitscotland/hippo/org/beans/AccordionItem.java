package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:accordionItem")
@Node(jcrType = "bloat:accordionItem")
public class AccordionItem extends BaseDocument {

    @HippoEssentialsGenerated(internalName = "bloat:heading")
    public String getHeading() {
        return getSingleProperty("bloat:heading");
    }

    @HippoEssentialsGenerated(internalName = "bloat:mainAccordionBlocks", allowModifications = false)
    public List<?> getMainAccordionBlocks() {
        return getChildBeansByName("bloat:mainAccordionBlocks");
    }

}
