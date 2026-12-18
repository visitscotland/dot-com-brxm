package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:stepByStep")
@Node(jcrType = "bloat:stepByStep")
public class StepByStep extends BaseDocument {
    static final String TITLE_PROPERTY = "bloat:title";
    static final String PRIMARY_SEQUENCE_PROPERTY = "bloat:Primary Sequence";
    static final String PRIMARY_SEQUENCE_TITLE_PROPERTY = "bloat:primarySequenceTitle";
    static final String PRIMARY_SEQUENCE_INTRO_PROPERTY = "bloat:primarySequenceIntroduction";
    static final String SECONDARY_SEQUENCE_PROPERTY = "bloat:Secondary Sequence";
    static final String SECONDARY_SEQUENCE_TITLE_PROPERTY = "bloat:secondarySequenceTitle";
    static final String SECONDARY_SEQUENCE_LANGUAGE = "bloat:secondarySequenceLanguage";
    static final String SECONDARY_SEQUENCE_INTRO_PROPERTY = "bloat:secondarySequenceIntroduction";

    @HippoEssentialsGenerated(internalName = "bloat:Primary Sequence", allowModifications = false)
    public List<StepByStepCompound> getPrimarySequence() {
        return getChildBeansByName(PRIMARY_SEQUENCE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:Secondary Sequence", allowModifications = false)
    public List<StepByStepCompound> getSecondarySequence() {
        return getChildBeansByName(SECONDARY_SEQUENCE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:primarySequenceTitle")
    public String getPrimarySequenceTitle() {
        return getSingleProperty(PRIMARY_SEQUENCE_TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:secondarySequenceTitle")
    public String getSecondarySequenceTitle() {
        return getSingleProperty(SECONDARY_SEQUENCE_TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:primarySequenceIntroduction")
    public String getPrimarySequenceIntroduction() {
        return getSingleProperty(PRIMARY_SEQUENCE_INTRO_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:secondarySequenceLanguage")
    public String getSecondarySequenceLanguage() {
        return getSingleProperty(SECONDARY_SEQUENCE_LANGUAGE);
    }

    @HippoEssentialsGenerated(internalName = "bloat:secondarySequenceIntroduction")
    public String getSecondarySequenceIntroduction() {
        return getSingleProperty(SECONDARY_SEQUENCE_INTRO_PROPERTY);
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
