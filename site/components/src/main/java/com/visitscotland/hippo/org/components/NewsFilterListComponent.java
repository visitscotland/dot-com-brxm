/*
 * JIRA to move filter classes and interfaces to a new package:
 * https://jira.visitscotland.com/browse/ORG-369
 */
package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.NewsDocument;
import org.hippoecm.hst.content.beans.query.HstQuery;
import org.hippoecm.hst.content.beans.query.exceptions.FilterException;
import org.hippoecm.hst.content.beans.query.filter.BaseFilter;
import org.hippoecm.hst.content.beans.query.filter.Filter;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.parameters.ParametersInfo;
import org.hippoecm.repository.util.DateTools;
import org.onehippo.cms7.essentials.components.info.EssentialsPageable;
import org.onehippo.cms7.essentials.components.paging.Pageable;

import java.util.Calendar;
import java.util.List;


@ParametersInfo(type = NewsFilterListComponentInfo.class)
public class NewsFilterListComponent extends FilterListComponent {

    static final String HIDE_FUTURE_ITEMS_URL_FILTER_PARAM = "hideFutureItems";
    static final String HIDE_EVENT_SCOTLAND_NEWS_FILTER_PARAM = "eventScotlandNews";
    static final String ES_CATEGORY= "eventscotland.news";
    static final String HIDE_CORONAVIRUS_NEWS_FILTER_PARAM = "coronavirusNews";
    static final String CV_CATEGORY= "coronavirus";
    static final String HIDE_RESPONSIBLE_TOURISM_NEWS_FILTER_PARAM = "responsibleTourismNews";
    static final String RESPONSIBLE_TOURISM_CATEGORY = "responsible.tourism";
    static final String HIDE_RESEARCH_INSIGHTS_NEWS_FILTER_PARAM = "researchInsightsNews";
    static final String RESEARCH_INSIGHTS_CATEGORY = "research.and.insights";


    @Override
    protected void populateRequest(HstRequest request, EssentialsPageable paramInfo, Pageable<? extends HippoBean> pageable) {
        this.isEventScotlandNews(paramInfo);
        this.isCoronavirusNews(paramInfo);
        this.isResponsibleTourismNews(paramInfo);
        this.isResearchInsightsNews(paramInfo);
        super.populateRequest(request, paramInfo, pageable);
    }


    @Override
    protected void contributeAndFilters(List<BaseFilter> filters, HstRequest req, HstQuery query) throws FilterException {
        super.contributeAndFilters(filters, req, query);
        optionallyFilterOutFutureItems(filters, req, query);
        optionallyFilterEventScotlandNews(filters,req,query);
        optionallyFilterCoronavirusNews(filters,req,query);
        optionallyFilterResponsibleTourismNews(filters,req,query);
        optionallyFilterResearchInsightsNews(filters,req,query);
    }


    /**
     * Inspired by EssentialsNewsComponent.contributeAndFilters().
     */
    private void optionallyFilterOutFutureItems(List<BaseFilter> filters, HstRequest req, HstQuery query) throws FilterException {
        if (isHideFutureItems(req)) {
            Filter filter = query.createFilter();
            filter.addLessOrEqualThan(NewsDocument.DATE_PROPERTY, Calendar.getInstance(), DateTools.Resolution.DAY);
            filters.add(filter);
        }
    }


    private boolean isHideFutureItems(HstRequest req) {
        String hideFutureItems = getAndSanitizeAnyParam(req, HIDE_FUTURE_ITEMS_URL_FILTER_PARAM);
        log.debug("{}: [{}].", HIDE_FUTURE_ITEMS_URL_FILTER_PARAM, hideFutureItems);
        return Boolean.parseBoolean(hideFutureItems);
    }

    protected boolean isEventScotlandNews(EssentialsPageable paramInfo) {
        Boolean isESNews = paramInfo.getShowPagination();
        if (isESNews == null) {
            log.debug("EventScotlandNews not configured.");
            return true;
        } else {
            log.debug("isESNews"+isESNews);
            return isESNews;
        }
    }
    private boolean isHideEventScotlandNews(HstRequest req) {
        String hideEventScotlandNews = getAndSanitizeAnyParam(req,HIDE_EVENT_SCOTLAND_NEWS_FILTER_PARAM);
        log.debug("{}: [{}].", HIDE_EVENT_SCOTLAND_NEWS_FILTER_PARAM, hideEventScotlandNews);
        return Boolean.parseBoolean(hideEventScotlandNews);
    }

    private void optionallyFilterEventScotlandNews(List<BaseFilter> filters, HstRequest req, HstQuery query ) throws FilterException {
        if (isHideEventScotlandNews(req)) {
            Filter filter = query.createFilter();
            filter.addContains(NewsDocument.CATEGORIES,ES_CATEGORY);
            filters.add(filter);
        }
    }


    protected boolean isCoronavirusNews(EssentialsPageable paramInfo) {
        Boolean isCVNews = paramInfo.getShowPagination();
        if (isCVNews == null) {
            log.debug("coronavirusNews not configured.");
            return true;
        } else {
            log.debug("isCVNews"+isCVNews);
            return isCVNews;
        }
    }
    private boolean isHideCoronavirusNews(HstRequest req) {
        String hideCoronavirusNews = getAndSanitizeAnyParam(req,HIDE_CORONAVIRUS_NEWS_FILTER_PARAM);
        log.debug("{}: [{}].", HIDE_CORONAVIRUS_NEWS_FILTER_PARAM, hideCoronavirusNews);
        return Boolean.parseBoolean(hideCoronavirusNews);
    }

    private void optionallyFilterCoronavirusNews(List<BaseFilter> filters, HstRequest req, HstQuery query ) throws FilterException {
        if (isHideCoronavirusNews(req)) {
            Filter filter = query.createFilter();
            filter.addContains(NewsDocument.CATEGORIES,CV_CATEGORY);
            filters.add(filter);
        }
    }

    protected boolean isResponsibleTourismNews(EssentialsPageable paramInfo) {
        Boolean isResponsibleTourismNews = paramInfo.getShowPagination();
        if (isResponsibleTourismNews == null) {
            log.debug("responsibleTourismNews not configured.");
            return true;
        } else {
            log.debug("isResponsibleTourismNews" + isResponsibleTourismNews);
            return isResponsibleTourismNews;
        }
    }
    private boolean isHideResponsibleTourismNews(HstRequest req) {
        String hideResponsibleTourismNews = getAndSanitizeAnyParam(req,HIDE_RESPONSIBLE_TOURISM_NEWS_FILTER_PARAM);
        log.debug("{}: [{}].", HIDE_RESPONSIBLE_TOURISM_NEWS_FILTER_PARAM, hideResponsibleTourismNews);
        return Boolean.parseBoolean(hideResponsibleTourismNews);
    }

    private void optionallyFilterResponsibleTourismNews(List<BaseFilter> filters, HstRequest req, HstQuery query ) throws FilterException {
        if (isHideResponsibleTourismNews(req)) {
            Filter filter = query.createFilter();
            filter.addContains(NewsDocument.CATEGORIES,RESPONSIBLE_TOURISM_CATEGORY);
            filters.add(filter);
        }
    }

    protected boolean isResearchInsightsNews(EssentialsPageable paramInfo) {
        Boolean isResearchInsightsNews = paramInfo.getShowPagination();
        if (isResearchInsightsNews == null) {
            log.debug("researchInsightsNews not configured.");
            return true;
        } else {
            log.debug("isResearchInsightsNews" + isResearchInsightsNews);
            return isResearchInsightsNews;
        }
    }
    private boolean isHideResearchInsightsNews(HstRequest req) {
        String hideResearchInsightsNews = getAndSanitizeAnyParam(req,HIDE_RESEARCH_INSIGHTS_NEWS_FILTER_PARAM);
        log.debug("{}: [{}].", HIDE_RESEARCH_INSIGHTS_NEWS_FILTER_PARAM, hideResearchInsightsNews);
        return Boolean.parseBoolean(hideResearchInsightsNews);
    }

    private void optionallyFilterResearchInsightsNews(List<BaseFilter> filters, HstRequest req, HstQuery query ) throws FilterException {
        if (isHideResearchInsightsNews(req)) {
            Filter filter = query.createFilter();
            filter.addContains(NewsDocument.CATEGORIES,RESEARCH_INSIGHTS_CATEGORY);
            filters.add(filter);
        }
    }


}
