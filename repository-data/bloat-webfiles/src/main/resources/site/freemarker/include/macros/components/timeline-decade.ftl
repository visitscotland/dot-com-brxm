 <#macro documentTimelineDecade document wrapperClass htmlWrapper="header">
    <@requireModule key="vs-timeline" script="true" style="true" />

     <#list document as decadeBlock>
        <#assign decadeTitle=decadeBlock.document.title?replace('[^a-zA-Z0-9]', '', 'r')>

        <section class="vs-timeline__section" id="${decadeTitle}">
            <#if decadeBlock.document.image?has_content>
                <@hst.link var="bannerImage" hippobean=decadeBlock.document.image.original />
                <@hst.link var="bannerImageSM" hippobean=decadeBlock.document.image.sm/>
                <@hst.link var="bannerImageMD" hippobean=decadeBlock.document.image.md/>
                <@hst.link var="bannerImageLG" hippobean=decadeBlock.document.image.lg/>
                <@hst.link var="bannerImageXL" hippobean=decadeBlock.document.image.xl/>
            </#if>
    
            <${htmlWrapper} <#if !decadeBlock.document.image?has_content>
                class="banner banner--default"<#else/>
                class="banner lazyload" 
                style="background-image: url(${bannerImageLG});" 
                data-bgset="${bannerImageSM} 320w [(max-width: 360px)] | 
                ${bannerImageMD} 720w [(max-width: 720px)] | 
                ${bannerImageLG} 1280w [(max-width: 1280px)] | 
                ${bannerImageXL}" data-sizes="auto"</#if>>
                    <div class="vs-timeline__decade-heading">
                        <h2 data-aos="zoom-out-down" data-aos-duration="300">${decadeBlock.document.title}</h2>
                    </div>
            </${htmlWrapper}>

            <ul class="vs-timeline__content-list">
                <@documentTimelineEntry document=decadeBlock.document.timelineEntryBlocks wrapperClass="background-auto" />
            </ul>
        </section>
    </#list>
</#macro>
 