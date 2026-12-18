package com.visitscotland.hippo.org.beans.imagesets;

import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoGalleryImageBean;
import org.hippoecm.hst.content.beans.standard.HippoGalleryImageSet;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;

@HippoEssentialsGenerated(internalName = "bloat:primary")
@Node(jcrType = "bloat:primary")
public class Primary extends HippoGalleryImageSet {
    static final String XS_PROPERTY = "bloat:xs";
    static final String SM_PROPERTY = "bloat:sm";
    static final String MD_PROPERTY = "bloat:md";
    static final String LG_PROPERTY = "bloat:lg";
    static final String XL_PROPERTY = "bloat:xl";
    static final String CREDIT_PROPERTY = "bloat:credit";
    static final String NAVIGATIONCARDPORTRAIT = "bloat:navigationCardPortrait";
    static final String NAVIGATIONCARDLANDSCAPE = "bloat:navigationCardLandscape";

    @HippoEssentialsGenerated(internalName = "bloat:xs")
    public HippoGalleryImageBean getXs() {
        return getBean(XS_PROPERTY, HippoGalleryImageBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:sm")
    public HippoGalleryImageBean getSm() {
        return getBean(SM_PROPERTY, HippoGalleryImageBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:md")
    public HippoGalleryImageBean getMd() {
        return getBean(MD_PROPERTY, HippoGalleryImageBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:lg")
    public HippoGalleryImageBean getLg() {
        return getBean(LG_PROPERTY, HippoGalleryImageBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:xl")
    public HippoGalleryImageBean getXl() {
        return getBean(XL_PROPERTY, HippoGalleryImageBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:credit")
    public String getCredit() {
        return getSingleProperty(CREDIT_PROPERTY);
    }

    @HippoEssentialsGenerated(internalName = "bloat:navigationCardPortrait")
    public HippoGalleryImageBean getNavigationCardPortrait() {
        return getBean(NAVIGATIONCARDPORTRAIT, HippoGalleryImageBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:navigationCardLandscape")
    public HippoGalleryImageBean getNavigationCardLandscape() {
        return getBean(NAVIGATIONCARDLANDSCAPE, HippoGalleryImageBean.class);
    }

    @HippoEssentialsGenerated(internalName = "bloat:navigationCardLarge")
    public HippoGalleryImageBean getNavigationCardLarge() {
        return getBean("bloat:navigationCardLarge", HippoGalleryImageBean.class);
    }
}
