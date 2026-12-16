package com.visitscotland.org.util;

import com.visitscotland.hippo.org.beans.Include;
import com.visitscotland.hippo.org.beans.StandardArticle;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.core.component.HstRequest;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

public class ProjectDocumentUtils {

    private static final Logger LOG = LoggerFactory.getLogger(ProjectDocumentUtils.class);

    public List<? extends HippoBean> getContentBlock(HippoBean document) {

        if (document instanceof StandardArticle) {
            return ((StandardArticle) document).getMainArticleBlocks().stream()
                .map(doc -> (doc instanceof Include ? (((Include) doc).getDocument()) : doc))
                .collect(Collectors.toList());
        } else {
            //TODO Review what to do with other document types
            return Collections.emptyList();
        }
    }

    public HippoBean getContentBean(final HstRequest hstRequest) {
        return hstRequest.getRequestContext().getContentBean();
    }

}
