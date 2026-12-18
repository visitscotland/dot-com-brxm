package com.visitscotland.org.factory;

import com.visitscotland.org.brxm.HippoUtils;
import com.visitscotland.hippo.org.beans.Contact;
import com.visitscotland.hippo.org.beans.ContactList;
import com.visitscotland.hippo.org.beans.FundingList;
import com.visitscotland.hippo.org.beans.FundingProgramme;
import com.visitscotland.org.model.ContactListModule;
import com.visitscotland.org.model.FundingListModule;
import org.hippoecm.hst.container.RequestContextProvider;
import org.hippoecm.hst.content.beans.query.HstQuery;
import org.hippoecm.hst.content.beans.query.HstQueryManager;
import org.hippoecm.hst.content.beans.query.exceptions.QueryException;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.content.beans.standard.HippoBeanIterator;
import org.hippoecm.hst.core.request.HstRequestContext;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.jcr.Node;
import java.util.ArrayList;
import java.util.List;

public class FundingListFactory {

    //TODO: To be Converted to a Spring Component
    private static final Logger LOG = LoggerFactory.getLogger(FundingListFactory.class);

    private HippoUtils utils = new HippoUtils();

    public FundingListModule getModule(FundingList document){
        FundingListModule module = new FundingListModule();

        module.setDocument(document);
        module.setTitle(document.getTitle());
        module.setItems(getProgrammes(document.getFolder().getNode()));

        return module;
    }

    private List<FundingProgramme> getProgrammes(Node folder) {
        List<FundingProgramme> documents = new ArrayList<>();
        HstRequestContext requestContext = RequestContextProvider.get();
        HstQueryManager hstQueryManager = requestContext.getQueryManager();
        try {
            Node scope = (folder != null ? folder : requestContext.getSiteContentBaseBean().getNode());
            HstQuery query = hstQueryManager.createQuery(scope, true, FundingProgramme.class);

            HippoBeanIterator iterator = query.execute().getHippoBeans();

            while (iterator.hasNext()) {
                documents.add((FundingProgramme) iterator.nextHippoBean());
            }
        } catch (QueryException e){
            LOG.error("An error has occurred while retrieving the Funding Programmes", e);
        }

        return documents;
    }
}
