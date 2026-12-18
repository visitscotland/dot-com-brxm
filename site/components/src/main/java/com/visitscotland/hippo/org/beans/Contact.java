package com.visitscotland.hippo.org.beans;

import com.visitscotland.hippo.org.beans.imagesets.Primary;
import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.content.beans.standard.HippoHtml;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:Contact")
@Node(jcrType = "bloat:Contact")
public class Contact extends BaseDocument {
    static final String DEPARTMENT_PROPERTY = "bloat:department";
    static final String PERSONAL_NUMBER_PROPERTY = "bloat:personalnumber";
    static final String OUT_OF_HOURS_NUMBER_PROPERTY = "bloat:outofhoursnumber";
    static final String TEAM_CONTACT_NUMBER_PROPERTY = "bloat:teamcontactnumber";
    static final String EMAIL_PROPERTY = "bloat:email";
    static final String TEAM_EMAIL_PROPERTY = "bloat:teamemail";
    static final String SUMMARY_PROPERTY = "bloat:summary";
    static final String SALARY_PROPERTY = "bloat:salary";
    static final String BIOGRAPHY_PROPERTY = "bloat:biography";
    static final String REGISTER_OF_INTERESTS_PROPERTY = "bloat:registerofinterests";
    static final String JOB_TITLE_PROPERTY = "bloat:jobtitle";
    static final String ADDRESS_PROPERTY = "bloat:address";
    static final String FIRST_NAME_PROPERTY = "bloat:firstname";
    static final String LAST_NAME_PROPERTY = "bloat:lastname";
    static final String IMAGE_PROPERTY = "bloat:image";
    static final String CONTACT_PREFERENCE_PROPERTY = "bloat:contactPreference";

    @HippoEssentialsGenerated(internalName = "bloat:department")
    public String getDepartment() {
        return getSingleProperty(DEPARTMENT_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:personalnumber")
    public String getPersonalnumber() {
        return getSingleProperty(PERSONAL_NUMBER_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:outofhoursnumber")
    public String getOutofhoursnumber() {
        return getSingleProperty(OUT_OF_HOURS_NUMBER_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:teamcontactnumber")
    public String getTeamcontactnumber() {
        return getSingleProperty(TEAM_CONTACT_NUMBER_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:email")
    public String getEmail() {
        return getSingleProperty(EMAIL_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:teamemail")
    public String getTeamemail() {
        return getSingleProperty(TEAM_EMAIL_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:summary")
    public String getSummary() {
        return getSingleProperty(SUMMARY_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:salary")
    public String getSalary() {
        return getSingleProperty(SALARY_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:biography")
    public HippoHtml getBiography() {
        return getHippoHtml(BIOGRAPHY_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:registerofinterests")
    public HippoBean getRegisterofinterests() {
        return getLinkedBean(REGISTER_OF_INTERESTS_PROPERTY, HippoBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:jobtitle")
    public String getJobtitle() {
        return getSingleProperty(JOB_TITLE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:address")
    public String getAddress() {
        return getSingleProperty(ADDRESS_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:firstname")
    public String getFirstname() {
        return getSingleProperty(FIRST_NAME_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:lastname")
    public String getLastname() {
        return getSingleProperty(LAST_NAME_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:image")
    public Primary getImage() {
        return getLinkedBean(IMAGE_PROPERTY, Primary.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:contactPreference")
    public String getContactPreference() {
        return getSingleProperty(CONTACT_PREFERENCE_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:theme")
    public String getTheme() {
        return getSingleProperty("bloat:theme");
    }
}
