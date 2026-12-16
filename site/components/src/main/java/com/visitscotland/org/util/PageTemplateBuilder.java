package com.visitscotland.org.util;

import com.visitscotland.hippo.org.beans.*;
import com.visitscotland.org.factory.*;
import com.visitscotland.org.model.BaseModule;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.core.component.HstRequest;

import java.util.ArrayList;
import java.util.List;

public class PageTemplateBuilder {

    static final String PAGE_ITEMS = "pageItems";

    private final ContactListFactory contactListFactory;
    private final FundingListFactory fundingListFactory;
    private final NewsListFactory newsListFactory;
    private final IndustryEventListFactory industryEventListFactory;
    private final ContentFormFactory formFactory;
    private final ProjectDocumentUtils utils;

    public PageTemplateBuilder() {
        // TODO Integrate Spring Framework
        contactListFactory = new ContactListFactory();
        fundingListFactory = new FundingListFactory();
        newsListFactory = new NewsListFactory();
        industryEventListFactory = new IndustryEventListFactory();
        formFactory = new ContentFormFactory();
        utils = new ProjectDocumentUtils();
    }

    public void addModules(HstRequest request) {
        List<? extends HippoBean> contentBlock = utils.getContentBlock(getDocument(request));
        List<BaseModule> modules = new ArrayList<>();
        for (HippoBean document : contentBlock) {
            modules.add(getModuleForDocument(document));
        }
        request.setModel(PAGE_ITEMS, modules);
    }

    private BaseModule getModuleForDocument(HippoBean document) {
        if (document instanceof ContactList) {
            return contactListFactory.getModule((ContactList) document);
        } else if (document instanceof FundingList) {
            return fundingListFactory.getModule((FundingList) document);
        } else if (document instanceof NewsList) {
            return newsListFactory.getModule((NewsList) document);
        } else if (document instanceof IndustryEventsList) {
            return industryEventListFactory.getModule((IndustryEventsList) document);
        } else if (document instanceof ContentForm) {
            return formFactory.getModule((ContentForm) document);
        }
        else {
            return new BaseModule(document);
        }
    }

    private HippoBean getDocument(HstRequest request) {
        return (HippoBean) request.getAttribute("document");
    }

}
