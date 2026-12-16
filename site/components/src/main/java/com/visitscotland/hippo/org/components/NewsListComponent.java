package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.NewsDocument;
import org.hippoecm.hst.content.beans.query.HstQuery;
import org.hippoecm.hst.content.beans.query.exceptions.FilterException;
import org.hippoecm.hst.content.beans.query.filter.BaseFilter;
import org.hippoecm.hst.content.beans.query.filter.Filter;
import org.hippoecm.hst.core.component.HstRequest;
import org.onehippo.cms7.essentials.components.EssentialsNewsComponent;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.List;


public class NewsListComponent extends EssentialsNewsComponent {

    public static final String ES_CATEGORY = "eventscotland.news";
    public static final String CV_CATEGORY = "coronavirus";
    public static final String RESPONSIBLE_TOURISM_CATEGORY = "responsible.tourism";
    public static final String RESEARCH_INSIGHTS_CATEGORY = "research.and.insights";
    private static Logger log = LoggerFactory.getLogger(NewsListComponent.class);


    @Override
    protected void contributeAndFilters(List<BaseFilter> filters, HstRequest req, HstQuery query) {
        super.contributeAndFilters(filters, req, query);
        NewsListComponentInfo param = this.getComponentParametersInfo(req);

        if (param.getEventScotlandNews()) {
            try {
                Filter filter = query.createFilter();
                filter.addContains(NewsDocument.CATEGORIES, ES_CATEGORY);
                filters.add(filter);
            } catch (FilterException e) {
                log.error("An exception occurred while trying to create a query filter for getting ES news items: {}", e);
            }
        }

        if (param.getCoronavirusNews()) {
            try {
                Filter filter = query.createFilter();
                filter.addContains(NewsDocument.CATEGORIES, CV_CATEGORY);
                filters.add(filter);
            } catch (FilterException e) {
                log.error("An exception occurred while trying to create a query filter for getting Coronavirus news items: {}", e);
            }
        }

        if (param.getResponsibleTourismNews()) {
            try {
                Filter filter = query.createFilter();
                filter.addContains(NewsDocument.CATEGORIES, RESPONSIBLE_TOURISM_CATEGORY);
                filters.add(filter);
            } catch (FilterException e) {
                log.error("An exception occurred while trying to create a query filter for getting Responsible Tourism news items: {}", e);
            }
        }

        if (param.getResearchInsightsNews()) {
            try {
                Filter filter = query.createFilter();
                filter.addContains(NewsDocument.CATEGORIES, RESEARCH_INSIGHTS_CATEGORY);
                filters.add(filter);
            } catch (FilterException e) {
                log.error("An exception occurred while trying to create a query filter for getting Research & Insights news items: {}", e);
            }
        }
    }

}
