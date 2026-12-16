/*
 * JIRA to move filter classes and interfaces to a new package:
 * https://jira.visitscotland.com/browse/ORG-369
 */
package com.visitscotland.hippo.org.components;


import org.hippoecm.hst.core.parameters.Parameter;
import org.onehippo.cms7.essentials.components.info.EssentialsListComponentInfo;


public interface FilterListComponentInfo extends EssentialsListComponentInfo {

    @Parameter(name = "filterFields")
    String getFilterFields();

    @Parameter(name = "namespace", defaultValue = "bloat")
    String getNamespace();
}
