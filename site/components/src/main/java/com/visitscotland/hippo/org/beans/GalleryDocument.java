package com.visitscotland.hippo.org.beans;

import org.hippoecm.hst.content.beans.Node;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.content.beans.standard.HippoMirrorBean;
import org.onehippo.cms7.essentials.dashboard.annotations.HippoEssentialsGenerated;
import java.util.List;

@HippoEssentialsGenerated(internalName = "bloat:galleryDocument")
@Node(jcrType = "bloat:galleryDocument")
public class GalleryDocument extends BaseDocument {

    public static final String NULL_RETURN = "NULL";
    static final String ITEM_BLOCKS_PROPERTY = "bloat:itemBlocks";
    static final String ITEM_IMAGE_LINK_PROPERTY = "hippogallerypicker:imagelink";
    static final String ITEM_LINK_PROPERTY = "hippo:mirror";

    @HippoEssentialsGenerated(internalName = "bloat:itemBlocks", allowModifications = false)
    public List<?> getItemBlocks() {
        return getChildBeansByName(ITEM_BLOCKS_PROPERTY);
    }

    public List<?> getItemImageLinks() {
        return getChildBeans(ITEM_IMAGE_LINK_PROPERTY);
    }

    public List<?> getItemLinks() {
        return getChildBeans(ITEM_LINK_PROPERTY);
    }

    /**
    * Convenience method for freemarker template to establish type of an object, or the type of the referenced object if the object is a link. <p> This method saves the template having to write code like this: <#if o.referencedBean.class.simpleName == 'VideoDocument'> <p> This method does not work recursively so if the parameter contains recursively nested items, a type of MirrorBean will be returned. <p> Typically a template calls getItemBlocks() above and then iterates thorough the collection, querying the type of the block so it can take the appropriate action.  The documentation suggests adding a getType() method to new compound fields but we are using built in compounds.  The alternative would be to extend the built in compounds just to add a getType() method for the template.
    * @return The simple name of the object's class or the simple name ofthe referenced object's class is the parameter represents a link/mirror. Returns "NULL" if param is null or referenced param is null (for mirror).
    */
    public static String getType(Object o) {
        if (o == null) {
            return NULL_RETURN;
        }
        if (o instanceof HippoMirrorBean) {
            HippoBean hb = ((HippoMirrorBean) o).getReferencedBean();
            if (hb == null) {
                return NULL_RETURN;
            }
            return hb.getClass().getSimpleName();
        }
        return o.getClass().getSimpleName();
    }

}
