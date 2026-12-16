package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import java.util.Calendar;

@HippoEssentialsGenerated(internalName = "bloat:eventsdocument")
@Node(jcrType = "bloat:eventsdocument")
public class EventsDocument extends BaseDocument {
    public static final String JCR_TYPE = "bloat:eventsdocument";
    public static final String DATE_PROPERTY = "bloat:date";
    public static final String END_DATE_PROPERTY = "bloat:enddate";
    static final String TITLE_PROPERTY = "bloat:title";
    static final String VENUE_PROPERTY = "bloat:venue";
    public static final String EVENT_TOPICS_PROPERTY = "bloat:eventtopics";
    static final String SHORT_DESCRIPTION_PROPERTY = "bloat:shortdescription";
    static final String LONG_DESCRIPTION_PROPERTY = "bloat:longdescription";
    static final String PRICE_PROPERTY = "bloat:price";
    static final String INCLUDES_VAT_PROPERTY = "bloat:includesvat";
    static final String EMAIL_ADDRESS_PROPERTY = "bloat:emailaddress";
    static final String BOOKING_URL_PROPERTY = "bloat:bookingurl";
    static final String ORGANISER_PROPERTY = "bloat:organiser";
    static final String PHONE_NUMBER_PROPERTY = "bloat:phonenumber";
    static final String WEBSITE_PROPERTY = "bloat:website";
    static final String LOCATIONS_PROPERTY = "bloat:locations";
    static final String BUSINESS_TYPES_PROPERTY = "bloat:businesstypes";

    /** 
     * Get the title of the document.
     * @return the title
     */
    @HippoEssentialsGenerated(internalName = "bloat:title")
    public String getTitle() {
        return getSingleProperty(TITLE_PROPERTY);
    }

    /** 
     * Get the date of the document, i.e. the start date of the event.
     * @return the (start) date
     */
    @HippoEssentialsGenerated(internalName = "bloat:date")
    public Calendar getDate() {
        return getSingleProperty(DATE_PROPERTY);
    }

    /** 
     * Get the end date of the document, i.e. the end date of the event.
     * @return the end date
     */
    @HippoEssentialsGenerated(internalName = "bloat:enddate")
    public Calendar getEndDate() {
        return getSingleProperty(END_DATE_PROPERTY);
    }

    /** 
     * Get the short description of the document.
     * @return the short description
     */
    @HippoEssentialsGenerated(internalName = "bloat:shortdescription")
    public String getShortdescription() {
        return getSingleProperty(SHORT_DESCRIPTION_PROPERTY);
    }

    /** 
     * Get the venue of the document.
     * @return the venue
     */
    @HippoEssentialsGenerated(internalName = "bloat:venue")
    public String getVenue() {
        return getSingleProperty(VENUE_PROPERTY);
    }

    /** 
     * Get the price from the document.
     * @return the price
     */
    @HippoEssentialsGenerated(internalName = "bloat:price")
    public String getPrice() {
        return getSingleProperty(PRICE_PROPERTY);
    }

    /** 
     * Get the includes vat option of the document.
     * @return includes vat
     */
    @HippoEssentialsGenerated(internalName = "bloat:includesvat")
    public Boolean getIncludesvat() {
        return getSingleProperty(INCLUDES_VAT_PROPERTY);
    }

    /** 
     * Get the email address of the document.
     * @return the email address
     */
    @HippoEssentialsGenerated(internalName = "bloat:emailaddress")
    public String getEmailaddress() {
        return getSingleProperty(EMAIL_ADDRESS_PROPERTY);
    }

    /** 
     * Get the booking URL of the document.
     * @return the booking URL
     */
    @HippoEssentialsGenerated(internalName = "bloat:bookingurl")
    public String getBookingurl() {
        return getSingleProperty(BOOKING_URL_PROPERTY);
    }

    /** 
     * Get the organiser of the document.
     * @return the organiser
     */
    @HippoEssentialsGenerated(internalName = "bloat:organiser")
    public String getOrganiser() {
        return getSingleProperty(ORGANISER_PROPERTY);
    }

    /** 
     * Get the website of the document.
     * @return the website
     */
    @HippoEssentialsGenerated(internalName = "bloat:website")
    public String getWebsite() {
        return getSingleProperty(WEBSITE_PROPERTY);
    }

    /** 
     * Get the long description of the document.
     * @return the long description
     */
    @HippoEssentialsGenerated(internalName = "bloat:longdescription")
    public HippoHtml getLongdescription() {
        return getHippoHtml(LONG_DESCRIPTION_PROPERTY);
    }

    /** 
     * Get the event topic of the document.
     * @return the event topic
     */
    @HippoEssentialsGenerated(internalName = "bloat:eventtopics")
    public String[] getEventtopics() {
        return getMultipleProperty(EVENT_TOPICS_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:phonenumber")
    public String getPhone() {
        return getSingleProperty(PHONE_NUMBER_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:businesstypes")
    public String[] getBusinesstypes() {
        return getMultipleProperty(BUSINESS_TYPES_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:theme")
    public String getTheme() {
        return getSingleProperty("bloat:theme");
    }

    @HippoEssentialsGenerated(internalName = "bloat:locations")
    public String[] getLocations() {
        return getMultipleProperty(LOCATIONS_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:eventthemes")
    public String[] getEventthemes() {
        return getMultipleProperty("bloat:eventthemes");
    }

    @HippoEssentialsGenerated(internalName = "bloat:eventsuitable")
    public String[] getEventsuitable() {
        return getMultipleProperty("bloat:eventsuitable");
    }

    @HippoEssentialsGenerated(internalName = "bloat:bookingLinkStyle")
    public String getBookingLinkStyle() {
        return getSingleProperty("bloat:bookingLinkStyle");
    }
}
