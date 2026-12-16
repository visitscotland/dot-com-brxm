/*
 * JIRA to move filter classes and interfaces to a new package:
 * https://jira.visitscotland.com/browse/ORG-369
 */
package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.NewsDocument;
import org.hippoecm.hst.core.parameters.Parameter;


public interface NewsFilterListComponentInfo extends FilterListComponentInfo {

    @Override
    @Parameter(name = "filterFields", defaultValue = "categories,regions")
    String getFilterFields();

    @Override
    @Parameter(name = "documentTypes", defaultValue = NewsDocument.JCR_TYPE)
    String getDocumentTypes();

    @Override
    @Parameter(name = "sortField", defaultValue = NewsDocument.DATE_PROPERTY)
    String getSortField();

    @Override
    @Parameter(name = "sortOrder", defaultValue = DESC)
    String getSortOrder();
}
