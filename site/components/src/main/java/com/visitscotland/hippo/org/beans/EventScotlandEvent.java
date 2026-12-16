package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import java.util.Calendar;
import com.visitscotland.hippo.org.beans.imagesets.Primary;

@HippoEssentialsGenerated(internalName = "bloat:eventScotlandEvent")
@Node(jcrType = "bloat:eventScotlandEvent")
public class EventScotlandEvent extends BaseDocument {
    public static final String JCR_TYPE = "bloat:eventScotlandEvent";
    public static final String START_DATE_PROPERTY = "bloat:startdate";
    public static final String END_DATE_PROPERTY = "bloat:enddate";
    static final String TITLE_PROPERTY = "bloat:title";
    static final String EVENT_TYPES_PROPERTY = "bloat:eventtype";
    static final String SUMMARY_PROPERTY = "bloat:summary";
    static final String LOCATION_PROPERTY = "bloat:location";
    static final String IMAGE_PROPERTY = "bloat:image";
    static final String FUNDING_PROGRAMMES_PROPERTY = "bloat:fundingprogrammes";
    static final String URL_PROPERTY = "bloat:url";
    static final String LOCATIONS_PROPERTY = "bloat:locations";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:location")
    public String getLocation() {
        return getSingleProperty(LOCATION_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:url")
    public String getUrl() {
        return getSingleProperty(URL_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:summary")
    public String getSummary() {
        return getSingleProperty(SUMMARY_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean(IMAGE_PROPERTY, Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:startdate")
    public Calendar getStartdate() {
        return getSingleProperty(START_DATE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:enddate")
    public Calendar getEnddate() {
        return getSingleProperty(END_DATE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:eventtype")
    public String[] getEventtype() {
        return getMultipleProperty(EVENT_TYPES_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:fundingprogrammes")
    public String[] getFundingprogrammes() {
        return getMultipleProperty(FUNDING_PROGRAMMES_PROPERTY);
    }

    public boolean isEventInPast() {
        Calendar endDate = getEnddate();
        Calendar yesterday = Calendar.getInstance();
        yesterday.add(Calendar.DAY_OF_YEAR, -1);
        return endDate.before(yesterday);
    }

    @HippoEssentialsGenerated(internalName = "bloat:locations")
    public String[] getLocations() {
        return getMultipleProperty(LOCATIONS_PROPERTY);
    }
}
