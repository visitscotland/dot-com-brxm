package com.visitscotland.hippo.org.beans;


import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoDocument;


@Node(jcrType="bloat:basedocument")
public class BaseDocument extends HippoDocument {

    /**
     * @return JCR Type value of @Node annotation if it exists, else empty string.
     */
    public String getJCRType(){
        if(this.getClass().isAnnotationPresent(Node.class)){
            Node annotation = this.getClass().getAnnotation(Node.class);
            return annotation.jcrType();
        }
        return "";
    }
}
