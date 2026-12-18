package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import java.util.Calendar;

@HippoEssentialsGenerated(internalName = "bloat:deadline")
@Node(jcrType = "bloat:deadline")
public class Deadline extends HippoCompound {
    @HippoEssentialsGenerated(internalName = "bloat:round")
    public String getRound() {
        return getSingleProperty("bloat:round");
    }

    @HippoEssentialsGenerated(internalName = "bloat:eventsFromDate")
    public Calendar getEventsFromDate() {
        return getSingleProperty("bloat:eventsFromDate");
    }

    public Calendar getValidDeadlineDate() {
        Calendar validDate = getDeadlineDatetime();
        Calendar today = Calendar.getInstance();
        if (validDate.after(today))
            return validDate;
        else
            return null;
    }

    @HippoEssentialsGenerated(internalName = "bloat:deadlineDatetime")
    public Calendar getDeadlineDatetime() {
        return getSingleProperty("bloat:deadlineDatetime");
    }
}
