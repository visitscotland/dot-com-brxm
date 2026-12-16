<#macro compoundVideo item source>
    <@requireModule key="vs-video-player" script="true" style="true" />

    <#assign videoOrientation = '' >

    <#if document.videoOrientation??>
        <#assign videoOrientation = document.videoOrientation>
    </#if>

    <div class="container" data-test="content-block-video">
        <div class="row">
            <div class="col-12<#if source != 'accordionItem'> col-lg-7</#if>">
                <div data-test="content-block-video">
                    <h2 data-test="content-block-video-heading">${item.title}</h2>
                    <#if videoOrientation == "Portrait">
                </div>
            </div>
        </div>
        <div class="row justify-content-lg-center">
            <div class="col-12 col-lg-7 col-xl-3">
                <div data-test="document-video">
                    </#if>
                    <vs-video-player
                        data-vue="vs-video-player"
                        class="mt-3"
                        url="${item.videoLink}"
                        :lazyload="true"
                        title="${item.title?replace('"', '&apos;')}"
                        orientation="${videoOrientation}"
                    ></vs-video-player>
                </div>
            </div>
        </div>
    </div>
</#macro>
