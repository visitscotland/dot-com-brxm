package com.visitscotland.org.factory;

import com.visitscotland.hippo.org.beans.NewsList;
import com.visitscotland.org.model.NewsListModule;
import org.hippoecm.hst.container.RequestContextProvider;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.onehippo.forge.selection.hst.contentbean.ValueList;
import org.onehippo.forge.selection.hst.util.SelectionUtil;
import org.springframework.stereotype.Component;

import java.util.Map;

@Component
public class NewsListFactory<T extends HippoBean> {

        public NewsListModule getModule(NewsList document){
        NewsListModule module = new NewsListModule<T>();

        module.setDocument(document);
        module.setFilter(document.getCategory());
        module.setTitle(document.getTitle());

        return module;
    }

    /**
     * TODO: Move to hippoUtils
     * TODO: make cacheable (for 5-30 mins)
     * @param valueListIdentifier
     * @return
     */
    public Map<String, String> getValueMap(String valueListIdentifier) {
        ValueList valueList = SelectionUtil.getValueListByIdentifier(valueListIdentifier, RequestContextProvider.get());
        return SelectionUtil.valueListAsMap(valueList);
    }
}
