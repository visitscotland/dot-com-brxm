<#macro compoundImage item>
    <@hst.setBundle basename="image"/>
    <@hst.link var="img" hippobean=item.imagelink.original/>
    <@hst.link var="imgSM" hippobean=item.imagelink.sm/>
    <@hst.link var="imgMD" hippobean=item.imagelink.md/>
    <@hst.link var="imgLG" hippobean=item.imagelink.lg/>
    <@hst.link var="imgXL" hippobean=item.imagelink.xl/>
    <div class="container" data-test="content-block-image">
        <div class="row">
            <div class="col-12 col-lg-7">
                <figure>
                    <img
                        width="1920"
                        height="1280"
                        alt="${item.imagelink.description}"
                        class="lazyload w-100"
                        loading="lazy"
                        src="data:image/gif;base64,R0lGODlhAQABAAAAACH5BAEKAAEALAAAAAABAAEAAAICTAEAOw=="
                        data-src="${imgLG}"
                        data-srcset="${imgSM} 320w,
                                                    ${imgMD} 720w,
                                                    ${imgLG} 1280w,
                                                    ${imgXL} 1920w"
                    />
                    <div class="row mt-2">
                        <#if item.imagelink.description?has_content>
                            <div class="col-12 col-md-6 text-muted font-size-xxs" data-test="content-block-description">${item.imagelink.description}</div>
                        </#if>
                        <#if item.imagelink.credit?has_content>
                            <@fmt.message key="image.credit" var="credit"/>
                            <div class="col-12 col-md-6 text-md-right text-muted font-size-xxs" data-test="content-block-credit">${credit} ${item.imagelink.credit}</div>
                        </#if>
                    </div>
                </figure>
            </div>
        </div>
    </div>
</#macro>
