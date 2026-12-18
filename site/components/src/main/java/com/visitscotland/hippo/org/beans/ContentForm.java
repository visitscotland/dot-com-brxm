package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:ContentForm")
@Node(jcrType = "bloat:ContentForm")
public class ContentForm extends BaseDocument {

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean("bloat:image", Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:anchorId")
    public String getAnchorId() {
        return getSingleProperty("bloat:anchorId");
    }

    @HippoEssentialsGenerated(internalName = "bloat:mirror")
    public HippoBean getMirror() {
        return getLinkedBean("bloat:mirror", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:body")
    public HippoHtml getBody() {
        return getHippoHtml("bloat:body");
    }

    @HippoEssentialsGenerated(internalName = "bloat:file")
    public HippoBean getFile() {
        return getLinkedBean("bloat:file", HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:background")
    public String getBackground() {
        return getSingleProperty("bloat:background");
    }

}
