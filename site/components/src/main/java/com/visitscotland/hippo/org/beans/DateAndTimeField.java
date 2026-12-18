package com.visitscotland.hippo.org.beans;

import com.onehippo.cms7.eforms.hst.model.AbstractField;
import com.onehippo.cms7.eforms.hst.model.Form;

public class DateAndTimeField extends AbstractField {

    private Long length;
    private Boolean includetime;
    private Boolean includeEndDate;

    public DateAndTimeField(DateAndTimeFieldBean bean, Form form) {
        super(bean, form);
        this.length = bean.getLength();
        this.includetime = bean.getIncludetime();
        this.includeEndDate = bean.getIncludeEndDate();
    }

    public long getLength() {
        return length;
    }

    public Boolean getIncludetime() {
        return includetime;
    }

    public Boolean getIncludeEndDate() {
        return includeEndDate;
    }

    @Override
    public String toString() {
        final StringBuilder sb = new StringBuilder();
        sb.append("DateAndTimeField");
        sb.append("{length=").append(length);
        sb.append(",includetime=").append(includetime);
        sb.append(",includeEndDate=").append(includeEndDate);
        sb.append('}');
        return sb.toString();
    }

}
