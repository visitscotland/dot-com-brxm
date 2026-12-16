<#macro documentGallery document wrapperClass>
    <@requireModule key="vs-gallery" script="true" style="true"/>
    <@requireModule key="vs-video-player" script="true" style="true"/>
    <div class="<#if wrapperClass?has_content>${wrapperClass}</#if><#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <@editButton document/>
        <div class="py-lg clearfix" data-test="content-block-gallery">
            <div class="container">
                <#if document.title?? && document.title?has_content>
                    <h2 class="mb-5" data-test="gallery-title">${document.title?html}</h2>
                </#if>
                <vs-gallery class="vs-gallery vs-gallery--${document.itemBlocks?size}" data-vue="vs-gallery" :item-count="${document.itemBlocks?size}">
                    <#list document.itemBlocks as block>
                        <#if !block.referencedBean??>
                            <#if editMode >
                                <h3> A document has been hidden due to some missing data</h3>
                            </#if>
                            <#continue >
                        </#if>

                        <#assign blockType = document.getType(block.referencedBean)>
                        <#if blockType == 'Primary'>
                            <#assign image = block.referencedBean>
                            <#assign type = 'image'>
                        <#elseif blockType == 'VideoDocument'>
                            <#assign image = block.referencedBean.imageLink>
                            <#assign type = 'video'>
                        </#if>

                        <@hst.link var="img" hippobean=image.original/>
                        <@hst.link var="imgSM" hippobean=image.sm/>
                        <@hst.link var="imgMD" hippobean=image.md/>
                        <@hst.link var="imgLG" hippobean=image.lg/>
                        <@hst.link var="imgXL" hippobean=image.xl/>

                        <#if image.description??>
                            <#assign imageDescription = image.description?replace("'", "\'")?replace('"', '\"') />
                        </#if>

                        <#if blockType == 'VideoDocument' && block.referencedBean.title??>
                            <#assign videoTitle = block.referencedBean.title?replace("'", "&apos;")?replace('"', "&apos;") />
                        <#else>
                            <#assign videoTitle = '' />
                        </#if>

                        <a href="${img}"
                            title="<#if image.description??>${image.description}</#if>"
                            alt="<#if image.description??>${image.description}</#if>"
                            class="lazyload vs-gallery__item vs-gallery__item--item-${block?counter} vs-gallery__item--${type}"
                            data-bg="${imgMD}"
                            data-photoswipe-item='{
                                "title": "<div class=\"pl-3 text-left\"><#if image.description??><h3 class=\"h6 my-0\">${imageDescription}</h3></#if><#if image.credit??><p class=\"font-size-xs\">Image Credit: ${image.credit}</p></div></#if>",
                                "images": {
                                    "sm": {
                                        "src":"${imgSM}",
                                        "w":"${image.sm.width?replace(',','')}",
                                        "h":"${image.sm.height?replace(',','')}"
                                    },
                                    "md": {
                                        "src":"${imgMD}",
                                        "w":"${image.md.width?replace(',','')}",
                                        "h":"${image.md.height?replace(',','')}"
                                    },
                                    "lg": {
                                        "src":"${imgLG}",
                                        "w":"${image.lg.width?replace(',','')}",
                                        "h":"${image.lg.height?replace(',','')}"
                                    },
                                    "xl": {
                                        "src":"${imgXL}",
                                        "w":"${image.xl.width?replace(',','')}",
                                        "h":"${image.xl.height?replace(',','')}"
                                    }
                                },
                                "videoTitle": "${videoTitle}",
                                "video": "<#if blockType == 'VideoDocument'>${block.referencedBean.url}</#if>"
                            }'
                        >
                            <span class="sr-only">Gallery item ${block?index}</span>
                            <#if (block.referencedBean.title)??>
                                <span data-caption="true">${block.referencedBean.title}</span>
                            </#if>
                        </a>
                    </#list>
                </vs-gallery>
            </div>
        </div>
    </div>
</#macro>
