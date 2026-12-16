package com.visitscotland.org.forms;

import com.onehippo.cms7.eforms.hst.beans.FormBean;
import com.onehippo.cms7.eforms.hst.components.AutoDetectFormComponent;
import com.visitscotland.hippo.org.beans.ContentForm;
import com.visitscotland.hippo.org.beans.Include;
import com.visitscotland.hippo.org.beans.StandardArticle;
import com.visitscotland.org.page.StandardArticlePage;
import com.visitscotland.org.util.ProjectDocumentUtils;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.core.component.HstComponentException;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.component.HstResponse;
import org.hippoecm.hst.core.parameters.ParametersInfo;

import jakarta.annotation.Nullable;
import java.util.List;

import static com.visitscotland.org.util.Constants.DOCTYPE_CONTENTFORM;

@ParametersInfo(type = VsFormComponentInfo.class)
public class CustomAutoDetectFormComponent extends AutoDetectFormComponent {

    private static final String NO_INDEX = "noindex";

    StandardArticlePage standardArticlePage = new StandardArticlePage();
    private final ProjectDocumentUtils utils = new ProjectDocumentUtils();

    @Override
    public void doBeforeRender(HstRequest request, HstResponse response) throws HstComponentException {
        super.doBeforeRender(request, response);

        VsFormComponentInfo paramsInfo = this.getComponentParametersInfo(request);
        request.setModel(NO_INDEX, paramsInfo.getNoIndex());
    }

    @Override
    public FormBean getFormBean(final HstRequest hstRequest) {
        return  getFormBeanFromStandardArticlePage(hstRequest);
    }

    @Nullable
    private FormBean getFormBeanFromStandardArticlePage(final HstRequest hstRequest) {
        final HippoBean document = utils.getContentBean(hstRequest);
        if (isStandardArticle(document)) {
            final StandardArticle standardArticleDocument = getStandardArticle(document);
            List<? extends HippoBean> mainArticleBlocks = standardArticlePage.getMainArticleBlocks(standardArticleDocument);
            List<Include> includeComponentList = standardArticlePage.getIncludeComponents(mainArticleBlocks);
            ContentForm contentForm = getContentForm(includeComponentList);
            return getForm(contentForm);
        } else if (document instanceof FormBean) {
            return (FormBean) document;
        } else {
            return null;
        }
    }

    private boolean isStandardArticle(HippoBean hippoBean) {
        return hippoBean instanceof StandardArticle;
    }

    private StandardArticle getStandardArticle(HippoBean document) {
        return (StandardArticle) document;
    }

    private ContentForm getContentForm(List<Include> includeComponentList) {
        ContentForm contentForm = null;
        for (Include include : includeComponentList) {
            if (include.getDocument().getContentType().equals(DOCTYPE_CONTENTFORM)) {
                contentForm = (ContentForm) include.getDocument();
            }
        }
        return contentForm;
    }

    private FormBean getForm(ContentForm contentForm) {
        return (FormBean) contentForm.getMirror();
    }

}
