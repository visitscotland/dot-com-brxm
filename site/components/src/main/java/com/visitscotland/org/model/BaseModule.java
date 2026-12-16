package com.visitscotland.org.model;

import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.content.beans.standard.HippoCompound;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/** TODO: Rename to Module and refactor the code **/
public class BaseModule<T extends HippoBean> {

    protected static final Logger LOG = LoggerFactory.getLogger("Module");

    private T document;

    public BaseModule() {}
    public BaseModule(T document){
        this.document = document;
    }

    public String getType(){
        if (document != null){
            try {
                return document.getNode().getProperty("jcr:primaryType").getString();
            } catch (Exception e){
                // LOG.error("The type of document for {} is not available", document.getPath());
            }
        }
        return "";
    }

    public boolean isCmsCompound(){
        return document instanceof HippoCompound;
    }

    public T getDocument() {
        return document;
    }

    public void setDocument(T document) {
        this.document = document;
    }
}
