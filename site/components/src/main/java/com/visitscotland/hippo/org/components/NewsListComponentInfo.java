package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.NewsDocument;
import org.hippoecm.hst.core.parameters.Parameter;
import org.onehippo.cms7.essentials.components.info.EssentialsNewsComponentInfo;


public interface NewsListComponentInfo extends EssentialsNewsComponentInfo {

    @Override
    @Parameter(name = "path", hideInChannelManager = true)
    String getPath();

    @Override
    @Parameter(name = "includeSubtypes", defaultValue = "true", hideInChannelManager = true)
    Boolean getIncludeSubtypes();

    @Override
    @Parameter(name = "sortField", required = true, defaultValue = NewsDocument.DATE_PROPERTY, hideInChannelManager = true)
    String getSortField();

    @Override
    @Parameter(name = "sortOrder", required = true, defaultValue = DESC, hideInChannelManager = true)
    String getSortOrder();

    @Override
    @Parameter(name = "documentDateField", required = true, defaultValue = NewsDocument.DATE_PROPERTY, hideInChannelManager = true)
    String getDocumentDateField();

    @Override
    @Parameter(name = "documentTypes", required = true, defaultValue = NewsDocument.JCR_TYPE, hideInChannelManager = true)
    String getDocumentTypes();

    @Parameter(name = "eventScotlandNews", defaultValue = "off", displayName = "EventScotland News")
     Boolean getEventScotlandNews();

    @Parameter(name = "coronavirusNews", defaultValue = "off", displayName = "Coronavirus News")
    Boolean getCoronavirusNews();

    @Parameter(name = "responsibleTourismNews", defaultValue = "off", displayName = "Responsible Tourism News")
    Boolean getResponsibleTourismNews();

    @Parameter(name = "researchInsightsNews", defaultValue = "off", displayName = "Research & Insights News")
    Boolean getResearchInsightsNews();
}
