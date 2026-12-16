/*
 * JIRA to move filter classes and interfaces to a new package:
 * https://jira.visitscotland.com/browse/ORG-369
 */
package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.EventScotlandEvent;
import org.hippoecm.hst.content.beans.query.HstQuery;
import org.hippoecm.hst.content.beans.query.exceptions.FilterException;
import org.hippoecm.hst.content.beans.query.filter.BaseFilter;
import org.hippoecm.hst.content.beans.query.filter.Filter;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;
import org.hippoecm.repository.util.DateTools;

import java.util.Calendar;
import java.util.List;


@ParametersInfo(type = EventScotlandFilterListComponentInfo.class)
public class EventScotlandEventFilterListComponent extends FilterListComponent {

    static final String HIDE_PAST_EVENTS_URL_FILTER_PARAM = "hidePastEvents";
    static final String HIDE_CURRENT_EVENTS_URL_FILTER_PARAM = "hideCurrentEvents";


    @Override
    protected void contributeAndFilters(List<BaseFilter> filters, HstRequest req, HstQuery query) throws FilterException {
        super.contributeAndFilters(filters, req, query);
        optionallyFilterOutCompletedEvents(filters, req, query);
        optionallyFilterOutCurrentEvents(filters,req,query);
        reOrder(req, query);
    }

    /**
     * Events are complete if their end date is in the past.
     * Inspired by EssentialsEventsComponent.contributeAndFilters()
     */
    private void optionallyFilterOutCompletedEvents(List<BaseFilter> filters, HstRequest req, HstQuery query) throws FilterException {
        if (isHidePastEvents(req)) {
            Filter filter = query.createFilter();
            filter.addGreaterOrEqualThan(EventScotlandEvent.END_DATE_PROPERTY, Calendar.getInstance(), DateTools.Resolution.DAY);
            filters.add(filter);
        }
    }

    private void optionallyFilterOutCurrentEvents(List<BaseFilter> filters, HstRequest req, HstQuery query) throws FilterException {
        if (isCurrentEvent(req)) {
            Filter filter = query.createFilter();
            filter.addLessThan(EventScotlandEvent.END_DATE_PROPERTY, Calendar.getInstance(), DateTools.Resolution.DAY);
            filters.add(filter);
        }
    }
    private boolean isCurrentEvent(HstRequest req) {
        String isCurrentEvent = getAndSanitizeAnyParam(req, HIDE_CURRENT_EVENTS_URL_FILTER_PARAM);
        log.debug("{}: [{}].", HIDE_CURRENT_EVENTS_URL_FILTER_PARAM, isCurrentEvent);
        return Boolean.parseBoolean(isCurrentEvent);
    }


    private boolean isHidePastEvents(HstRequest req) {
        String hidePastEvents = getAndSanitizeAnyParam(req, HIDE_PAST_EVENTS_URL_FILTER_PARAM);
        log.debug("{}: [{}].", HIDE_PAST_EVENTS_URL_FILTER_PARAM, hidePastEvents);
        return Boolean.parseBoolean(hidePastEvents);
    }

    private void reOrder(HstRequest req, final HstQuery query) {
        if (isHidePastEvents(req)) {
            query.addOrderByAscending(EventScotlandEvent.START_DATE_PROPERTY);
            query.addOrderByAscending(EventScotlandEvent.END_DATE_PROPERTY);
        } else if (isCurrentEvent(req)) {
            query.addOrderByDescending(EventScotlandEvent.START_DATE_PROPERTY);
            query.addOrderByDescending(EventScotlandEvent.END_DATE_PROPERTY);
        }
    }
}
