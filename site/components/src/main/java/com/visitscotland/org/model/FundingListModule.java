package com.visitscotland.org.model;

import com.visitscotland.hippo.org.beans.FundingList;
import com.visitscotland.hippo.org.beans.FundingProgramme;

import java.util.List;

public class FundingListModule extends BaseModule<FundingList> {

    List<FundingProgramme> items;

    private String title;

    public List<FundingProgramme> getItems() {
        return items;
    }

    public void setItems(List<FundingProgramme> items) {
        this.items = items;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }
}
