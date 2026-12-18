<#macro documentUgc document wrapperClass>
    <@requireModule key="vs-ugc" script="true" style="true" />

    <#if document??>
        <div class="ugc<#if wrapperClass?has_content> ${wrapperClass}</#if><#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>" <#if document.anchorId?has_content> id="${formatAsId(document.anchorId)}"</#if>>
            <@editButton document/>
            <div class="container py-lg" data-test="ugc">
            <#if document.title?? && document.title?has_content>
                <div class="row">
                    <div class="col-12 col-lg-7">
                        <h2>${document.title?html}</h2>
                    </div>
                </div>
            </#if>

            <#assign introduction><@hst.html hippohtml=document.introduction /></#assign>
            <#if introduction?has_content>
                <div class="row">
                    <div class="col-12 col-lg-7">${introduction}</div>
                </div>
            </#if>

                <div class="row">
                    <div class="col-12">
                        <vs-ugc
                            data-vue="vs-ugc"
                            storystream-wrapper="${document.storystreamWrapperId}"
                            storystream-app="${document.storystreamAppId}"
                        ></vs-ugc>
                    </div>
                </div>
            </div>
        </div>
    </#if>
</#macro>
