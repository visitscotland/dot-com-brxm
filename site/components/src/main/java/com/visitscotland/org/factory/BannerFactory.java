package com.visitscotland.org.factory;

import com.visitscotland.hippo.org.beans.BannerSplitblock;
import com.visitscotland.hippo.org.beans.StandardArticle;
import com.visitscotland.org.model.BaseModule;
import com.visitscotland.org.util.ProjectDocumentUtils;
import org.hippoecm.hst.content.beans.standard.HippoBean;

public class BannerFactory {

    private final ProjectDocumentUtils utils;

    public BannerFactory(){
        //TODO Integrate Spring
        utils = new ProjectDocumentUtils();
    }
    public BaseModule<BannerSplitblock> getBanner(HippoBean document){
        if (document instanceof StandardArticle){
            for (HippoBean item : utils.getContentBlock(document)) {
                if (item instanceof BannerSplitblock){
                    return new BaseModule<>((BannerSplitblock) item);
                }
            }
        }
        return null;
    }
}
