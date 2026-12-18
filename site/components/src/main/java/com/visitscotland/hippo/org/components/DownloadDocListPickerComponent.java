package com.visitscotland.hippo.org.components;


import org.hippoecm.hst.content.beans.standard.HippoDocument;
import org.hippoecm.hst.core.parameters.ParametersInfo;
import org.onehippo.cms7.essentials.components.EssentialsListPickerComponent;
import org.onehippo.cms7.essentials.components.info.EssentialsListPickerComponentInfo;

import java.util.List;


@ParametersInfo(type = DownloadDocListPickerComponentInfo.class)
public class DownloadDocListPickerComponent extends EssentialsListPickerComponent {

    @Override
    public List<HippoDocument> getDocumentItems(EssentialsListPickerComponentInfo componentInfo) {
        DownloadDocListPickerComponentInfo listComponentInfo = (DownloadDocListPickerComponentInfo) componentInfo;
        List<HippoDocument> beans = super.getDocumentItems(componentInfo);

        addBeanForPath(listComponentInfo.getDocumentItem11(), beans);
        addBeanForPath(listComponentInfo.getDocumentItem12(), beans);
        addBeanForPath(listComponentInfo.getDocumentItem13(), beans);
        addBeanForPath(listComponentInfo.getDocumentItem14(), beans);
        addBeanForPath(listComponentInfo.getDocumentItem15(), beans);
        addBeanForPath(listComponentInfo.getDocumentItem16(), beans);
        addBeanForPath(listComponentInfo.getDocumentItem17(), beans);
        addBeanForPath(listComponentInfo.getDocumentItem18(), beans);
        addBeanForPath(listComponentInfo.getDocumentItem19(), beans);
        addBeanForPath(listComponentInfo.getDocumentItem20(), beans);

        return beans;
    }
}
