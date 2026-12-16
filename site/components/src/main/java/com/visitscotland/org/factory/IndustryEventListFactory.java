package com.visitscotland.org.factory;

import com.google.common.base.Strings;
import com.visitscotland.hippo.org.beans.IndustryEventsList;
import com.visitscotland.org.model.DropDownField;
import com.visitscotland.org.model.IndustryEventListModule;
import org.hippoecm.hst.container.RequestContextProvider;
import org.hippoecm.hst.resourcebundle.ResourceBundleRegistry;
import org.hippoecm.hst.site.HstServices;
import org.onehippo.forge.selection.hst.contentbean.ValueList;
import org.onehippo.forge.selection.hst.util.SelectionUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Locale;
import java.util.Map;
import java.util.ResourceBundle;

public class IndustryEventListFactory {

    public static final String VL_TT_LOCATIONS = "ttLocations";
    public static final String VL_TT_THEMES = "ttThemes";
    public static final String VL_TT_SUITABILITY = "ttSuitability";

    public static final String VL_EVENTS_LOCATIONS = "locations";
    public static final String VL_EVENTS_TOPICS = "eventTopics";

    private static final Logger logger = LoggerFactory.getLogger(IndustryEventListFactory.class);

    ResourceBundleRegistry registry = HstServices.getComponentManager().getComponent(ResourceBundleRegistry.class);


    public IndustryEventListModule getModule(IndustryEventsList document){
        IndustryEventListModule module = new IndustryEventListModule();
        module.setDocument(document);
        if (Boolean.TRUE.equals(document.getTravelTrade())){
            module.addFilter(createFilterList(VL_TT_LOCATIONS, "locations", "filter.label.event.locations"));
            module.addFilter(createFilterList(VL_TT_THEMES, "themes", "filter.label.events.themes"));
            module.addFilter(createFilterList(VL_TT_SUITABILITY, "suitability", "filter.label.events.suitable.for"));
        } else {
            module.addFilter(createFilterList(VL_EVENTS_LOCATIONS, "locations","filter.label.event.locations"));
            module.addFilter(createFilterList(VL_EVENTS_TOPICS, "eventtopics","filter.label.eventstopics"));
        }

        return module;
    }

    /**
     *
     * @param id
     * @param key
     * @param label
     * @return
     */
    private DropDownField createFilterList(String id, String key, String label){
        DropDownField field = new DropDownField();
        field.setId(key);
        field.setText(getLabel("list.components", label));
        field.setOptions(getValueMap(id));

        return field;
    }

    /**
     * TODO: Move to utils
     */
    public String getLabel(String bundleName, String key){
        return getResourceBundle(bundleName, key, null, false);
    }

    /**
     * TODO: BRING RESOURCE BUNDLE FROM DOT_COM
     */
    public String getResourceBundle(String bundleName, String key, Locale locale, boolean optional){

        ResourceBundle bundle = registry.getBundle(bundleName, locale);

        String value = null;

        if (bundle == null) {
            logger.warn("The resource bundle '{}' does not exist", bundleName);
        } else {
            if(bundle.containsKey(key)) {
                value = bundle.getString(key);
            }
            if (Strings.isNullOrEmpty(value) && !optional){
                logContentIssue("The label key {} does not exists for the English channel. Resource Bundle key {}", key, bundleName);
            }
        }

        return value;
    }

    private void logContentIssue(String s, String... params){
        logger.info(s, params);
    }

    /**
     * TODO: Move to utils
     */
    public Map<String, String> getValueMap(String valueListIdentifier) {
        ValueList valueList = SelectionUtil.getValueListByIdentifier(valueListIdentifier, RequestContextProvider.get());
        return SelectionUtil.valueListAsMap(valueList);
    }
}
