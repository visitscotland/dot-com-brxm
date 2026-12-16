package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import com.onehippo.cms7.eforms.hst.beans.AbstractFieldBean;
import com.onehippo.cms7.eforms.hst.beans.FieldType;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@Node(jcrType = "bloat:dateandtimefield")
public class DateAndTimeFieldBean extends AbstractFieldBean {

    public Long getLength() {
        final Long length = getSingleProperty("eforms:length");
        if (length == null) {
            return 0L;
        }
        return length;
    }

    @HippoEssentialsGenerated(internalName = "bloat:includetime")
    public Boolean getIncludetime() {
        Boolean includeTime = (Boolean) this.getSingleProperty("bloat:includetime");
        return includeTime == null ? false : includeTime;
    }

    @Override
    public FieldType getType() {
        return FieldType.TEXT;
    }

    @Override
    public String getFieldClass() {
        return DateAndTimeField.class.getName();
    }

    @HippoEssentialsGenerated(internalName = "bloat:includeEndDate")
    public Boolean getIncludeEndDate() {
        Boolean includeEndDate = (Boolean) this.getSingleProperty("bloat:includeEndDate");
        return includeEndDate == null ? false : includeEndDate;
    }

}
