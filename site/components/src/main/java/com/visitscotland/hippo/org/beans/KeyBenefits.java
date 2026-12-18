package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:keyBenefits")
@Node(jcrType = "bloat:keyBenefits")
public class KeyBenefits extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String KEY_BENEFIT_BLOCKS_PROPERTY = "bloat:keyBenefitBlocks";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:keyBenefitBlocks", allowModifications = false)
    public List<KeyBenefitsCompound> getKeyBenefitBlocks() {
        return getChildBeansByName(KEY_BENEFIT_BLOCKS_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }

    @HippoEssentialsGenerated(internalName = "bloat:background")
    public String getBackground() {
        return getSingleProperty("bloat:background");
    }
}
