package com.visitscotland.org.model;

import com.visitscotland.hippo.org.beans.BaseDocument;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class IndustryEventListModule extends BaseModule {

    List<DropDownField> filters;

    public List<DropDownField> getFilters() {
        return filters;
    }

    public void setFilters(List<DropDownField> filters) {
        this.filters = filters;
    }

    public void addFilter(DropDownField filter){
        if (filters == null){
            filters = new ArrayList<>();
        }
        filters.add(filter);
    }


}
