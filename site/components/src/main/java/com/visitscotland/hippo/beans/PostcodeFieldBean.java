package com.visitscotland.hippo.beans;

import org.hippoecm.hst.content.beans.Node;

import com.onehippo.cms7.eforms.hst.beans.AbstractFieldBean;
import com.onehippo.cms7.eforms.hst.beans.FieldType;

@Node(jcrType = "bloat:postcodefield")
public class PostcodeFieldBean extends AbstractFieldBean {

    public Long getLength() {
        Long length = (Long)this.getSingleProperty("eforms:length");
        return length == null ? 0L : length;
    }

    public Long getMinLength() {
        Long minlength = (Long)this.getSingleProperty("eforms:minlength");
        return minlength == null ? 0L : minlength;
    }

    public Long getMaxLength() {
        Long maxlength = (Long)this.getSingleProperty("eforms:maxlength");
        return maxlength == null ? 0L : maxlength;
    }

    public String getInitialValue() {
        return (String)this.getSingleProperty("eforms:initialvalue");
    }

    @Override
    public FieldType getType() {
        return FieldType.TEXT;
    }


    @Override public String getFieldClass() {
        return PostcodeField.class.getName();
    }
}
