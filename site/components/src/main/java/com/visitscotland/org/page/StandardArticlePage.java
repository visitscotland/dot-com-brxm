package com.visitscotland.org.page;

import com.visitscotland.hippo.org.beans.Include;
import com.visitscotland.hippo.org.beans.StandardArticle;
import org.hippoecm.hst.content.beans.standard.HippoBean;

import java.util.ArrayList;
import java.util.List;

public class StandardArticlePage {

    public List<? extends HippoBean> getMainArticleBlocks(StandardArticle standardArticle) {
        return standardArticle.getMainArticleBlocks();
    }

    public List<Include> getIncludeComponents(List<? extends HippoBean> hippoBeans) {
        List<Include> includeList = new ArrayList<>(hippoBeans.size());
        for (HippoBean hippoBean : hippoBeans) {
            if (isIncludeComponent(hippoBean)) {
                includeList.add(getIncludeComponent(hippoBean));
            }
        }
        return includeList;
    }

    public boolean isIncludeComponent(HippoBean hippoBean) {
        return hippoBean instanceof Include;
    }

    public Include getIncludeComponent(HippoBean hippoBean) {
        return (Include) hippoBean;
    }

}
