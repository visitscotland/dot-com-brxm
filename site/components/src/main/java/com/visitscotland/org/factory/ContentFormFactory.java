package com.visitscotland.org.factory;

import com.visitscotland.hippo.org.beans.ContentForm;
import com.visitscotland.org.model.ContentFormModule;

public class ContentFormFactory {

    public ContentFormModule getModule(ContentForm contentForm) {
        ContentFormModule formModule = new ContentFormModule();
        formModule.setDocument(contentForm);
        return formModule;
    }

}
