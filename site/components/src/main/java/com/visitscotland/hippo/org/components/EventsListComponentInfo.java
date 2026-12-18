package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.EventsDocument;
import org.hippoecm.hst.core.parameters.Parameter;
import org.onehippo.cms7.essentials.components.info.EssentialsEventsComponentInfo;


public interface EventsListComponentInfo extends EssentialsEventsComponentInfo {

    @Override
    @Parameter(name = "path", hideInChannelManager = true)
    String getPath();

    @Override
    @Parameter(name = "includeSubtypes", defaultValue = "true", hideInChannelManager = true)
    Boolean getIncludeSubtypes();

    @Override
    @Parameter(name = "sortField", required = true, defaultValue = EventsDocument.DATE_PROPERTY, hideInChannelManager = true)
    String getSortField();

    @Override
    @Parameter(name = "sortOrder", required = true, defaultValue = ASC, hideInChannelManager = true)
    String getSortOrder();

    @Override
    @Parameter(name = "documentDateField", required = true, defaultValue = EventsDocument.DATE_PROPERTY, hideInChannelManager = true)
    String getDocumentDateField();

    @Override
    @Parameter(name = "documentTypes", required = true, defaultValue = EventsDocument.JCR_TYPE, hideInChannelManager = true)
    String getDocumentTypes();

    @Parameter(name = "travelTradeEvents", defaultValue = "off", displayName = "Travel Trade Events")
    Boolean getTravelTradeEvents();

    @Parameter(name = "responsibleTourismEvents", defaultValue = "off", displayName = "Responsible Tourism Events")
    Boolean getResponsibleTourismEvents();
}
