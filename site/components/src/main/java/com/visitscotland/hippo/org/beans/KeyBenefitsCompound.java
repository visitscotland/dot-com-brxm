package com.visitscotland.hippo.org.beans;


import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;


@HippoEssentialsGenerated(internalName = "bloat:keyBenefitsCompound")
@Node(jcrType = "bloat:keyBenefitsCompound")
public class KeyBenefitsCompound extends HippoCompound {

    //These constants are provided for benefit of unit tests
    static final String BENEFIT_PROPERTY = "bloat:benefit";
    static final String DESCRIPTION_PROPERTY = "bloat:description";

    @HippoEssentialsGenerated(internalName = "bloat:benefit")
    public String getBenefit() {
        return getSingleProperty(BENEFIT_PROPERTY);
    }


    @HippoEssentialsGenerated(internalName = "bloat:description")
    public HippoHtml getDescription() {
        return getHippoHtml(DESCRIPTION_PROPERTY);
    }


    /**
     * Provided for template.
     */
    public String getType() {
        return getClass().getSimpleName();
    }
}
