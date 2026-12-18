package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import java.util.Calendar;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.onehippo.forge.beans.RelatedDocsBean;
import com.visitscotland.hippo.org.beans.CtaButtonCompound;

@HippoEssentialsGenerated(internalName = "bloat:fundingProgramme")
@Node(jcrType = "bloat:fundingProgramme")
public class FundingProgramme extends BaseDocument {
    public static final String JCR_TYPE = "bloat:fundingProgramme";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:introduction")
    public String getIntroduction() {
        return getSingleProperty("bloat:introduction");
    }

    @HippoEssentialsGenerated(internalName = "bloat:allYearRound")
    public Boolean getAllYearRound() {
        return getSingleProperty("bloat:allYearRound");
    }

    @HippoEssentialsGenerated(internalName = "bloat:contactIntro")
    public String getContactIntro() {
        return getSingleProperty("bloat:contactIntro");
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean("bloat:image", Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:icon")
    public Primary getIcon() {
        return getLinkedBean("bloat:icon", Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:download")
    public HippoBean getDownload() {
        return getLinkedBean("bloat:download", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:contact")
    public HippoBean getContact() {
        return getLinkedBean("bloat:contact", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:linkToApply")
    public HippoBean getLinkToApply() {
        return getLinkedBean("bloat:linkToApply", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:theme")
    public String getTheme() {
        return getSingleProperty("bloat:theme");
    }

    @HippoEssentialsGenerated(internalName = "bloat:deadlineBlocks", allowModifications = false)
    public List<Deadline> getDeadlineBlocks() {
        return getChildBeansByName("bloat:deadlineBlocks");
    }

    @HippoEssentialsGenerated(internalName = "bloat:stepByStep", allowModifications = false)
    public List<StepByStepCompound> getStepByStep() {
        return getChildBeansByName("bloat:stepByStep");
    }

    @HippoEssentialsGenerated(internalName = "relateddocs:docs")
    public List<HippoBean> getRelatedDocuments() {
        final RelatedDocsBean documents = getBean("relateddocs:docs");
        return documents.getDocs();
    }

    public List<Calendar> getValidDeadlineDates() {
        List<Calendar> allValidDates = new ArrayList<Calendar>();
        for (Deadline allBlocks : getDeadlineBlocks()) {
            Calendar deadline = allBlocks.getValidDeadlineDate();
            if (deadline != null) {
                allValidDates.add(deadline);
            }
        }
        Collections.sort(allValidDates);
        return allValidDates;
    }

    @HippoEssentialsGenerated(internalName = "bloat:appinfo")
    public String getAppinfo() {
        return getSingleProperty("bloat:appinfo");
    }

    @HippoEssentialsGenerated(internalName = "bloat:downloadinfo")
    public String getDownloadinfo() {
        return getSingleProperty("bloat:downloadinfo");
    }

    @HippoEssentialsGenerated(internalName = "bloat:summary")
    public String getSummary() {
        return getSingleProperty("bloat:summary");
    }

    @HippoEssentialsGenerated(internalName = "bloat:seoDescription")
    public String getSeoDescription() {
        return getSingleProperty("bloat:seoDescription");
    }

    @HippoEssentialsGenerated(internalName = "bloat:seoTitle")
    public String getSeoTitle() {
        return getSingleProperty("bloat:seoTitle");
    }

    @HippoEssentialsGenerated(internalName = "bloat:applicationLink")
    public CtaButtonCompound getApplicationLink() {
        return getBean("bloat:applicationLink", CtaButtonCompound.class);
    }
}
