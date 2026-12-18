package com.visitscotland.hippo.org.beans;

import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import org.hippoecm.hst.content.beans.Node;
import java.util.Calendar;
import org.hippoecm.hst.content.beans.standard.HippoHtml;

@HippoEssentialsGenerated(internalName = "bloat:TravelTradeEvent")
@Node(jcrType = "bloat:TravelTradeEvent")
public class TravelTradeEvent extends BaseDocument {

    public static final String JCR_TYPE = "bloat:TravelTradeEvent";

    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty("bloat:title");
    }

    @HippoEssentialsGenerated(internalName = "bloat:locations")
    public String[] getLocations() {
        return getMultipleProperty("bloat:locations");
    }

    @HippoEssentialsGenerated(internalName = "bloat:themes")
    public String[] getThemes() {
        return getMultipleProperty("bloat:themes");
    }

    @HippoEssentialsGenerated(internalName = "bloat:venue")
    public String getVenue() {
        return getSingleProperty("bloat:venue");
    }

    @HippoEssentialsGenerated(internalName = "bloat:price")
    public String getPrice() {
        return getSingleProperty("bloat:price");
    }

    @HippoEssentialsGenerated(internalName = "bloat:website")
    public String getWebsite() {
        return getSingleProperty("bloat:website");
    }

    @HippoEssentialsGenerated(internalName = "bloat:theme")
    public String getTheme() {
        return getSingleProperty("bloat:theme");
    }

    @HippoEssentialsGenerated(internalName = "bloat:date")
    public Calendar getDate() {
        return getSingleProperty("bloat:date");
    }

    @HippoEssentialsGenerated(internalName = "bloat:enddate")
    public Calendar getEndDate() {
        return getSingleProperty("bloat:enddate");
    }

    @HippoEssentialsGenerated(internalName = "bloat:shortdescription")
    public String getShortdescription() {
        return getSingleProperty("bloat:shortdescription");
    }

    @HippoEssentialsGenerated(internalName = "bloat:includesvat")
    public Boolean getIncludesvat() {
        return getSingleProperty("bloat:includesvat");
    }

    @HippoEssentialsGenerated(internalName = "bloat:emailaddress")
    public String getEmailaddress() {
        return getSingleProperty("bloat:emailaddress");
    }

    @HippoEssentialsGenerated(internalName = "bloat:bookingurl")
    public String getBookingurl() {
        return getSingleProperty("bloat:bookingurl");
    }

    @HippoEssentialsGenerated(internalName = "bloat:organiser")
    public String getOrganiser() {
        return getSingleProperty("bloat:organiser");
    }

    @HippoEssentialsGenerated(internalName = "bloat:phonenumber")
    public String getPhonenumber() {
        return getSingleProperty("bloat:phonenumber");
    }

    @HippoEssentialsGenerated(internalName = "bloat:bookingLinkStyle")
    public String getBookingLinkStyle() {
        return getSingleProperty("bloat:bookingLinkStyle");
    }

    @HippoEssentialsGenerated(internalName = "bloat:suitability")
    public String[] getSuitability() {
        return getMultipleProperty("bloat:suitability");
    }

    @HippoEssentialsGenerated(internalName = "bloat:longdescription")
    public HippoHtml getLongdescription() {
        return getHippoHtml("bloat:longdescription");
    }
}
