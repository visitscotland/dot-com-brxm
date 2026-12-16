package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:splitBlock")
@Node(jcrType = "bloat:splitBlock")
public class SplitBlock extends BaseDocument {

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:body")
    public HippoHtml getBody() {
        return getHippoHtml("bloat:body");
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean("bloat:image", Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorLinkList")
    public List<AnchorLinkList> getAnchorLinkList() {
        return getChildBeansByName("bloat:anchorLinkList", AnchorLinkList.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:download")
    public HippoBean getDownload() {
        return getLinkedBean("bloat:download", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:alignImage")
    public String getAlignImage() {
        return getSingleProperty("bloat:alignImage");
    }

    @HippoEssentialsGenerated(internalName = "bloat:background")
    public String getBackground() {
        return getSingleProperty("bloat:background");
    }

    @HippoEssentialsGenerated(internalName = "bloat:showImageCaption")
    public Boolean getShowImageCaption() {
        return getSingleProperty("bloat:showImageCaption");
    }

    @HippoEssentialsGenerated(internalName = "bloat:ctaButton")
    public CtaButtonCompound getCtaButton() {
        return getBean("bloat:ctaButton", CtaButtonCompound.class);
    }

}
