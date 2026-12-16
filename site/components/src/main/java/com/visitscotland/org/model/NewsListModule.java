package com.visitscotland.org.model;

import org.hippoecm.hst.content.beans.standard.HippoBean;

public class NewsListModule<T extends HippoBean> extends BaseModule<T>{

    private String filter;
    private String title;

    public String getFilter() {
        return filter;
    }

    public void setFilter(String filter) {
        this.filter = filter;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }
}
