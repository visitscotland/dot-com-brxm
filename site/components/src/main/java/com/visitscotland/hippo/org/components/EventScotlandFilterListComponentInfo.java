/*
 * JIRA to move filter classes and interfaces to a new package:
 * https://jira.visitscotland.com/browse/ORG-369
 */
package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.EventScotlandEvent;
import org.hippoecm.hst.core.parameters.Parameter;


public interface EventScotlandFilterListComponentInfo extends FilterListComponentInfo {

    @Override
    @Parameter(name = "filterFields", defaultValue = "locations,eventtype,fundingprogrammes")
    String getFilterFields();

    @Override
    @Parameter(name = "documentTypes", defaultValue = EventScotlandEvent.JCR_TYPE)
    String getDocumentTypes();

}
