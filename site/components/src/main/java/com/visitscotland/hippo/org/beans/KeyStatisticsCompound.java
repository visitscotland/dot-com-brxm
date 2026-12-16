package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import java.util.List;
import com.visitscotland.hippo.org.beans.imagesets.Primary;

@HippoEssentialsGenerated(internalName = "bloat:keyStatisticsCompound")
@Node(jcrType = "bloat:keyStatisticsCompound")
public class KeyStatisticsCompound extends HippoCompound {

    //These constants are provided for benefit of unit tests
    static final String STATISTIC_PROPERTY = "bloat:statistic";
    static final String DESCRIPTION_PROPERTY = "bloat:description";
    static final String IMAGELINK_PROPERTY = "bloat:imagelink";

    @HippoEssentialsGenerated(internalName = "bloat:statistic")
    public String getStatistic() { return getSingleProperty(STATISTIC_PROPERTY); }

    @HippoEssentialsGenerated(internalName = "bloat:description")
    public String getDescription() {
        return getSingleProperty(DESCRIPTION_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:imagelink")
    public Primary getImagelink() {
        return getLinkedBean(IMAGELINK_PROPERTY, Primary.class);
    }

    /**
     * For benefit of Freemarker template.
     */
    public String getType() {
        return getClass().getSimpleName();
    }
}
