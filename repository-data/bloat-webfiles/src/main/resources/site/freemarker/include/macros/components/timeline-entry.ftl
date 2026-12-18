<#macro documentTimelineEntry document wrapperClass>
    <@requireModule key="vs-timeline" script="true" style="true" />

    <#list document as entryBlock>
        <li class="vs-timeline__content-list-item">
            <div class="container">
                <div class="row">
                    <div class="col-md-6 d-flex align-items-top flex-wrap">
                        <h2 class="vs-timeline__list-item-heading vs-timeline__list-item-heading--col-2">${entryBlock.title}</h2>
                        <div class="vs-timeline__list-item-body" data-aos="">
                            <@hst.html hippohtml=entryBlock.content/>
                        </div>
                    </div>

                    <div class="col-md-6 d-flex align-items-top flex-wrap">
                        <div class="vs-timeline__media-wrapper" data-aos="">
                            <#list entryBlock.mediaBlocks as block>
                                <div class="vs-timeline__image-responsive">
                                    <#if block.type == 'VideoLink'>
                                        <@requireModule key="vs-video-player" script="true" style="true" />
                                        <vs-video-player data-vue="vs-video-player" url="${block.link}" :has-transcript="false" showtext="Show video transcript" hidetext="Hide video transcript"
                                                         :lazyload="true">
                                            <div class="user-content"></div>
                                        </vs-video-player>
                                    <#elseif block.type == 'image'>
                                        <@hst.setBundle basename="image"/>
                                        <@hst.link var="img" hippobean=block.imagelink.original/>
                                        <@hst.link var="imgSM" hippobean=block.imagelink.sm/>
                                        <@hst.link var="imgMD" hippobean=block.imagelink.md/>
                                        <@hst.link var="imgLG" hippobean=block.imagelink.lg/>
                                        <@hst.link var="imgXL" hippobean=block.imagelink.xl/>

                                        <figure>
                                            <img width="1920" height="1280" alt="<#if block.imagelink.description?? && block.imagelink.description?length gt 0>${block.imagelink.description}<#elseif entryBlock.title?? && entryBlock.title?has_content>${entryBlock.title}</#if>" class="lazyload w-100" loading="lazy" src="data:image/gif;base64,R0lGODlhAQABAAAAACH5BAEKAAEALAAAAAABAAEAAAICTAEAOw==" data-src="${imgLG}"
                                                data-srcset="${imgSM} 320w,
                                                            ${imgMD} 720w,
                                                            ${imgLG} 1280w,
                                                            ${imgXL} 1920w"
                                            />
                                            <div class="row">
                                                <#if block.imagelink.credit?has_content>
                                                    <@fmt.message key="image.credit" var="credit"/>
                                                    <p class="col-12 text-muted font-size-xxs mt-2" data-test="content-block-credit">${credit} ${block.imagelink.credit}</p>
                                                </#if>
                                            </div>
                                        </figure>

                                    </#if>
                                </div>
                            </#list>
                        </div>
                    </div>

                </div>
            </div>
        </li>
    </#list>
</#macro>
