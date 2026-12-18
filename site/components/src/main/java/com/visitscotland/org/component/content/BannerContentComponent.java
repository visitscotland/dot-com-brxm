package com.visitscotland.org.component.content;

import com.visitscotland.hippo.org.beans.BannerSplitblock;
import com.visitscotland.hippo.org.beans.BaseDocument;
import com.visitscotland.org.factory.BannerFactory;
import com.visitscotland.org.model.BaseModule;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.component.HstResponse;
import org.onehippo.cms7.essentials.components.EssentialsContentComponent;

public class BannerContentComponent extends EssentialsContentComponent {

    public static final String DOCUMENT = "document";
    public static final String BANNER = "banner";
    private final BannerFactory bannerFactory;
    public BannerContentComponent(){
        bannerFactory = new BannerFactory();
    }

    @Override
    public void doBeforeRender(HstRequest request, HstResponse response) {
        super.doBeforeRender(request, response);

        BaseModule<BannerSplitblock> banner = bannerFactory.getBanner(getDocument(request));

        if (banner != null){
            request.setModel(BANNER, banner);
        }
    }

    /**
     * Return the document from the request
     *
     * @param request HstRequest
     * @return the main document of
     */
    protected BaseDocument getDocument(HstRequest request) {
        return (BaseDocument) request.getAttribute(DOCUMENT);
    }
}
