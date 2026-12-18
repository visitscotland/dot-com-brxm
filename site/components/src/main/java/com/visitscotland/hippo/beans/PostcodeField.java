package com.visitscotland.hippo.beans;

import com.onehippo.cms7.eforms.hst.model.AbstractField;
import com.onehippo.cms7.eforms.hst.model.Form;

public class PostcodeField extends AbstractField {

    private Long length;
    private long minLength;
    private long maxLength;
    private String initialValue;

    public PostcodeField(PostcodeFieldBean bean, Form form) {
        super(bean, form);
        this.length = bean.getLength();
    }

    public long getLength() {
        return length;
    }


    public void setLength(Long length) {
        this.length = length;
    }


    public long getMinLength() {
        return minLength;
    }


    public void setMinLength(long minLength) {
        this.minLength = minLength;
    }


    public long getMaxLength() {
        return maxLength;
    }


    public void setMaxLength(long maxLength) {
        this.maxLength = maxLength;
    }


    public String getInitialValue() {
        return initialValue;
    }


    public void setInitialValue(String initialValue) {
        this.initialValue = initialValue;
    }


    @Override
    public String toString() {
        final StringBuilder sb = new StringBuilder();
        sb.append("PostcodeField");
        sb.append("{length=").append(length);
        sb.append(",minLength=").append(this.minLength);
        sb.append(",maxLength=").append(this.maxLength);
        sb.append('}');
        return sb.toString();
    }


}
