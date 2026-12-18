/*
 * JIRA to move filter classes and interfaces to a new package:
 * https://jira.visitscotland.com/browse/ORG-369
 */
package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.EventsDocument;
import com.visitscotland.hippo.org.beans.TravelTradeEvent;
import org.hippoecm.hst.content.beans.query.HstQuery;
import org.hippoecm.hst.content.beans.query.exceptions.FilterException;
import org.hippoecm.hst.content.beans.query.filter.BaseFilter;
import org.hippoecm.hst.content.beans.query.filter.Filter;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;
import org.hippoecm.repository.util.DateTools;
import org.onehippo.cms7.essentials.components.info.EssentialsListComponentInfo;

import java.util.Calendar;
import java.util.List;


@ParametersInfo(type = EventsFilterListComponentInfo.class)
public class EventsFilterListComponent extends FilterListComponent {

    static final String HIDE_PAST_EVENTS_URL_FILTER_PARAM = "hidePastEvents";
    static final String TRAVEL_TRADE_EVENTS_FILTER_PARAM = "travelTradeEvents";

    @Override
    protected void contributeAndFilters(List<BaseFilter> filters, HstRequest req, HstQuery query) throws FilterException {
        super.contributeAndFilters(filters, req, query);
        optionallyFilterOutCompletedEvents(filters, req, query);
    }

    @Override
    protected <T extends EssentialsListComponentInfo> void applyExcludeScopes(HstRequest request, HstQuery query, T paramInfo) {
        try {
            String documentType = readBooleanParam(request, TRAVEL_TRADE_EVENTS_FILTER_PARAM)?
                TravelTradeEvent.JCR_TYPE: EventsDocument.JCR_TYPE;
            Filter filter = query.createFilter();
            filter.addEqualTo("jcr:primaryType", documentType);
            query.setFilter(filter);
        } catch (FilterException e) {
            log.error("The root document type filter could not be set", e);
        }
    }

    /**
     * Events are complete if their end date is in the past.
     * Inspired by EssentialsEventsComponent.contributeAndFilters()
     */
    private void optionallyFilterOutCompletedEvents(List<BaseFilter> filters, HstRequest req, HstQuery query) throws FilterException {
        if (isHidePastEvents(req)) {
            Filter filter = query.createFilter();
            filter.addGreaterOrEqualThan(EventsDocument.END_DATE_PROPERTY, Calendar.getInstance(), DateTools.Resolution.DAY);
            filters.add(filter);
        }
    }

    private boolean isHidePastEvents(HstRequest req) {
        return readBooleanParam(req, HIDE_PAST_EVENTS_URL_FILTER_PARAM);
    }

}
