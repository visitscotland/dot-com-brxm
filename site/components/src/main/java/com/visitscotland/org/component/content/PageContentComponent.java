package com.visitscotland.org.component.content;

import com.visitscotland.hippo.org.beans.BaseDocument;
import com.visitscotland.hippo.org.beans.Page;
import com.visitscotland.hippo.org.beans.TravelTradeEvent;
import com.visitscotland.org.util.PageTemplateBuilder;
import com.visitscotland.org.factory.IndustryEventListFactory;
import org.hippoecm.hst.container.RequestContextProvider;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.component.HstResponse;
import org.onehippo.cms7.essentials.components.EssentialsContentComponent;
import org.onehippo.forge.selection.hst.contentbean.ValueList;
import org.onehippo.forge.selection.hst.util.SelectionUtil;

import java.util.Map;

public class PageContentComponent<T extends Page> extends EssentialsContentComponent {

    public static final String DOCUMENT = "document";
    private final PageTemplateBuilder templateBuilder;

    public PageContentComponent(){
        //TODO: Convert to Spring Component
        templateBuilder = new PageTemplateBuilder();
    }

    @Override
    public void doBeforeRender(HstRequest request, HstResponse response) {
        super.doBeforeRender(request, response);
        if (getDocument(request).getJCRType().equals(TravelTradeEvent.JCR_TYPE)) {
            request.setModel(IndustryEventListFactory.VL_TT_LOCATIONS, getValueMap(IndustryEventListFactory.VL_TT_LOCATIONS));
            request.setModel(IndustryEventListFactory.VL_TT_SUITABILITY, getValueMap(IndustryEventListFactory.VL_TT_SUITABILITY));
            request.setModel(IndustryEventListFactory.VL_TT_THEMES, getValueMap(IndustryEventListFactory.VL_TT_THEMES));
        }
        templateBuilder.addModules(request);
    }

    /**
     * Return the document from the request
     *
     * @param request HstRequest
     * @return the main document of
     */
    protected BaseDocument getDocument(HstRequest request) {
        return (BaseDocument) request.getAttribute(DOCUMENT);
    }

    /**
     * TODO: Move to utils
     */
    public Map<String, String> getValueMap(String valueListIdentifier) {
        ValueList valueList = SelectionUtil.getValueListByIdentifier(valueListIdentifier, RequestContextProvider.get());
        return SelectionUtil.valueListAsMap(valueList);
    }

}
