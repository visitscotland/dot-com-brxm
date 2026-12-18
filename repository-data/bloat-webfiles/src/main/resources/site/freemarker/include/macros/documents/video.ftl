<#macro documentVideo document wrapperClass>
    <@requireModule key="vs-video-player" script="true" style="true" />

    <#assign videoOrientation = '' >

    <#if document.videoOrientation??>
        <#assign videoOrientation = document.videoOrientation>
    </#if>

    <div class="<#if wrapperClass?has_content>${wrapperClass}</#if><#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if> py-lg" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <div class="container" data-test="document-video">
            <div class="row justify-content-lg-center">
                <div class="col-12 col-lg-8">
                    <div data-test="document-video">
                        <h2 class="mb-3" data-test="document-video-heading">${document.title} - test</h2>
            <#if videoOrientation == "Portrait">
                    </div>
                </div>
            </div>
            <div class="row justify-content-lg-center">
                <div class="col-12 col-lg-8 col-xl-3">
                    <div data-test="document-video">
            </#if>
                        <vs-video-player
                            data-vue="vs-video-player"
                            class="mt-3 mb-3"
                            url="${document.url}"
                            title="${document.title?replace('"', '&apos;')}"
                            orientation="${videoOrientation}"
                        ></vs-video-player>
                    </div>
                </div>
            </div>
        </div>
    </div>
</#macro>
