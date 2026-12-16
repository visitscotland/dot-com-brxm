package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import com.visitscotland.hippo.org.beans.imagesets.Primary;
import com.visitscotland.hippo.org.beans.Include;
import org.hippoecm.hst.content.beans.standard.HippoBean;

@HippoEssentialsGenerated(internalName = "bloat:contentListCompound")
@Node(jcrType = "bloat:contentListCompound")
public class ContentListCompound extends HippoCompound {
    @HippoEssentialsGenerated(internalName = "bloat:heading")
    public String getHeading() {
        return getSingleProperty("bloat:heading");
    }

    @HippoEssentialsGenerated(internalName = "bloat:description")
    public HippoHtml getDescription() {
        return getHippoHtml("bloat:description");
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean("bloat:image", Primary.class);
    }

    /**
     * Provided for template.
     */
    public String getType() {
        return getClass().getSimpleName();
    }

    @HippoEssentialsGenerated(internalName = "bloat:include")
    public HippoBean getInclude() {
        return getLinkedBean("bloat:include", HippoBean.class);
    }
}
