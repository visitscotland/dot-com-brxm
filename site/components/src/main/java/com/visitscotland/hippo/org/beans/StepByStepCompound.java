package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import com.visitscotland.hippo.org.beans.CtaButtonCompound;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:stepByStepCompound")
@Node(jcrType = "bloat:stepByStepCompound")
public class StepByStepCompound extends HippoCompound {
    static final String STEP_TITLE_PROPERTY = "bloat:stepTitle";
    static final String DESCRIPTION_PROPERTY = "bloat:description";
    static final String DOWNLOAD_PROPERTY = "bloat:download";

    @HippoEssentialsGenerated(internalName = "bloat:stepTitle")
    public String getStepTitle() {
        return getSingleProperty(STEP_TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:description")
    public HippoHtml getDescription() {
        return getHippoHtml(DESCRIPTION_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:download")
    public HippoBean getDownload() {
        return getLinkedBean(DOWNLOAD_PROPERTY, HippoBean.class);
    }

    /**
     * For benefit of Freemarker template.
     */
    public String getType() {
        return getClass().getSimpleName();
    }

    @HippoEssentialsGenerated(internalName = "bloat:ctaButtonCompound")
    public CtaButtonCompound getCtaButtonCompound() {
        return getBean("bloat:ctaButtonCompound", CtaButtonCompound.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:mediaBlock", allowModifications = false)
    public List<?> getMediaBlock() {
        return getChildBeansByName("bloat:mediaBlock");
    }
}
