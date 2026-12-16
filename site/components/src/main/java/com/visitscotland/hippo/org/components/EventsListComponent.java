package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.EventsDocument;
import org.hippoecm.hst.content.beans.query.HstQuery;
import org.hippoecm.hst.content.beans.query.HstQueryResult;
import org.hippoecm.hst.content.beans.query.builder.HstQueryBuilder;
import org.hippoecm.hst.content.beans.query.exceptions.FilterException;
import org.hippoecm.hst.content.beans.query.exceptions.QueryException;
import org.hippoecm.hst.content.beans.query.filter.BaseFilter;
import org.hippoecm.hst.content.beans.query.filter.Filter;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.core.component.HstComponentException;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.component.HstResponse;
import org.hippoecm.hst.core.request.HstRequestContext;
import org.onehippo.cms7.essentials.components.EssentialsNewsComponent;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.List;


public class EventsListComponent extends EssentialsNewsComponent {

    public static final String TT_Topic = "travel.trade";
    public static final String RESPONSIBLE_TOURISM_CATEGORY = "responsible.tourism";
    private static Logger log = LoggerFactory.getLogger(EventsListComponent.class);

    @Override
    public void doBeforeRender(HstRequest request, HstResponse response) throws HstComponentException {
        HstRequestContext requestContext = request.getRequestContext();
        HippoBean scope = requestContext.getSiteContentBaseBean();
        HstQuery query = HstQueryBuilder.create(scope).ofTypes(EventsDocument.class).build();

        HstQueryResult hstQueryResult = null;
        try {
            hstQueryResult = query.execute();
        } catch (QueryException e) {
            log.error("An exception occurred while trying to execute an HstQuery: {}", e);
        }

        request.setAttribute(TT_Topic, hstQueryResult);
        request.setAttribute(RESPONSIBLE_TOURISM_CATEGORY, hstQueryResult);
        super.doBeforeRender(request, response);
    }


    @Override
    protected void contributeAndFilters(List<BaseFilter> filters, HstRequest req, HstQuery query) {
        super.contributeAndFilters(filters, req, query);
        EventsListComponentInfo param = this.getComponentParametersInfo(req);
        if (param.getTravelTradeEvents()) {
            try {
                Filter filter = query.createFilter();
                filter.addContains(EventsDocument.EVENT_TOPICS_PROPERTY, TT_Topic);
                filters.add(filter);
            } catch (FilterException e) {
                log.error("An exception occurred while trying to create a query filter for getting Travel Trade events items: {}", e);
            }
        }

        if (param.getResponsibleTourismEvents()) {
            try {
                Filter filter = query.createFilter();
                filter.addContains(EventsDocument.EVENT_TOPICS_PROPERTY, RESPONSIBLE_TOURISM_CATEGORY);
                filters.add(filter);
            } catch (FilterException e) {
                log.error("An exception occurred while trying to create a query filter for getting Responsible Tourism events items: {}", e);
            }
        }
    }
}
