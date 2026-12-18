package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.FundingProgramme;
import org.hippoecm.hst.core.parameters.Parameter;
import org.onehippo.cms7.essentials.components.info.EssentialsEventsComponentInfo;


public interface FundingListDocumentComponentInfo extends EssentialsEventsComponentInfo {

    @Override
    @Parameter(name = "documentTypes", required = true, defaultValue = FundingProgramme.JCR_TYPE, hideInChannelManager = true)
    String getDocumentTypes();
}
