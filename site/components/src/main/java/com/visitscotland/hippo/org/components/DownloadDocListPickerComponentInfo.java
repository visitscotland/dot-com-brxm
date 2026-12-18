package com.visitscotland.hippo.org.components;


import com.visitscotland.hippo.org.beans.Download;
import org.hippoecm.hst.core.parameters.FieldGroup;
import org.hippoecm.hst.core.parameters.FieldGroupList;
import org.hippoecm.hst.core.parameters.JcrPath;
import org.hippoecm.hst.core.parameters.Parameter;
import org.onehippo.cms7.essentials.components.info.EssentialsListPickerComponentInfo;


@FieldGroupList({
    @FieldGroup(value = { "document1", "document2", "document3", "document4", "document5", "document6", "document7", "document8", "document9", "document10", "document11", "document12", "document13",
        "document14", "document15", "document16", "document17", "document18", "document19", "document20" }) })
public interface DownloadDocListPickerComponentInfo extends EssentialsListPickerComponentInfo {

    String DOWNLOAD_DOC = Download.JCR_TYPE;

    @Override
    @Parameter(name = "document1")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem1();

    @Override
    @Parameter(name = "document2")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem2();

    @Override
    @Parameter(name = "document3")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem3();

    @Override
    @Parameter(name = "document4")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem4();

    @Override
    @Parameter(name = "document5")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem5();

    @Override
    @Parameter(name = "document6")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem6();

    @Override
    @Parameter(name = "document7")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem7();

    @Override
    @Parameter(name = "document8")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem8();

    @Override
    @Parameter(name = "document9")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem9();

    @Override
    @Parameter(name = "document10")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem10();

    @Parameter(name = "document11")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem11();

    @Parameter(name = "document12")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem12();

    @Parameter(name = "document13")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem13();

    @Parameter(name = "document14")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem14();

    @Parameter(name = "document15")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem15();

    @Parameter(name = "document16")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem16();

    @Parameter(name = "document17")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem17();

    @Parameter(name = "document18")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem18();

    @Parameter(name = "document19")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem19();

    @Parameter(name = "document20")
    @JcrPath(isRelative = true, pickerSelectableNodeTypes = { DOWNLOAD_DOC })
    String getDocumentItem20();
}
