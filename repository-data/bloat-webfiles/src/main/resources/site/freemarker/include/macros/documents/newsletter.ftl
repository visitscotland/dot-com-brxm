<#macro documentNewsletter document wrapperClass>

    <@hst.setBundle basename="image"/>
    <@hst.link var="img" hippobean=document.image.original/>
    <@hst.link var="imgSM" hippobean=document.image.sm/>
    <@hst.link var="imgMD" hippobean=document.image.md/>
    <@hst.link var="imgLG" hippobean=document.image.lg/>
    <@hst.link var="imgXL" hippobean=document.image.xl/>

    <div class="modal-item">
        <@editButton document/>
        <div class="modal-item__body text-center">
            <img
                width="720"
                height="480"
                alt="Newsletter image"
                class="lazyload"
                loading="lazy"
                src="data:image/gif;base64,R0lGODlhAQABAAAAACH5BAEKAAEALAAAAAABAAEAAAICTAEAOw=="
                data-src="${imgMD}"
                data-srcset="${imgSM} 320w,${imgMD} 720w"
            />
            <h4>${document.title}</h4>
            <p>${document.description}</p>
        </div>

        <div class="modal-item__footer text-center">
            <a
                class="button newsletter-btn"
                href="${document.url}"
                data-test="newsletter-btn"
                <#if document.linkAriaLabel?? && document.linkAriaLabel?length gt 0>aria-label="${document.linkAriaLabel!}"</#if>
            >
                ${label("modal", "modal.newsletter.signup")?html}
            </a>
        </div>
    </div>
</#macro>
