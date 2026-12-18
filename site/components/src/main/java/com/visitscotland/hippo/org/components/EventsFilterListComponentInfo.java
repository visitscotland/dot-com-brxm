/*
 * JIRA to move filter classes and interfaces to a new package:
 * https://jira.visitscotland.com/browse/ORG-369
 */
package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.EventsDocument;
import com.visitscotland.hippo.org.beans.TravelTradeEvent;
import org.hippoecm.hst.core.parameters.Parameter;


public interface EventsFilterListComponentInfo extends FilterListComponentInfo {

    @Override
    @Parameter(name = "filterFields", defaultValue = "eventthemes,eventsuitable,eventtopics,locations,suitability,themes")
    String getFilterFields();

    @Override
    @Parameter(name = "documentTypes", defaultValue = EventsDocument.JCR_TYPE+","+ TravelTradeEvent.JCR_TYPE)
    String getDocumentTypes();

    @Override
    @Parameter(name = "sortField", defaultValue = EventsDocument.DATE_PROPERTY)
    String getSortField();

    @Override
    @Parameter(name = "sortOrder", defaultValue = ASC)
    String getSortOrder();
}
