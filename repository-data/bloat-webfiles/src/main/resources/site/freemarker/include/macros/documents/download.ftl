<#macro documentDownload document wide headingSize="h2">
    <#assign downloadURL><@hst.link hippobean=document.file /></#assign>

    <#if document.language?? && document.language == 'gaelic'>
        <#assign publishedLabel>${label("download", "download.published.gaelic")?html}</#assign>
        <#assign downloadLabel>${label("download", "download.download.gaelic")?html}</#assign>
    <#else>
        <#assign publishedLabel>${label("download", "download.published")?html}</#assign>
        <#assign downloadLabel>${label("download", "download.download")?html}</#assign>
    </#if>

    <div class="download" data-test="download" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <@editButton document/>
        <div class="<#if wide == 'true'>d-md-flex</#if>">
            <div class="p-3">
                <div class="download__details">
                    <div class="download__details__icon">
                        <#assign fileType = "">
                        <#if downloadURL?ends_with("pdf")>
                            <#assign fileType = "-pdf">
                        <#elseif downloadURL?ends_with('xls') || downloadURL?ends_with('xlsx')>
                            <#assign fileType = "-excel">
                        <#elseif downloadURL?ends_with("doc") || downloadURL?ends_with("docx")>
                            <#assign fileType = "-word">
                        </#if>

                        <img width="50" height="75" src="<@hst.webfile path="/assets/dist/images/icons/download${fileType}.svg" />" alt="" loading="lazy" />
                    </div>
                    <${headingSize} class="h4 my-0" data-test="download-title">${document.title?html}</${headingSize}>

                    <p class="mt-0 mb-1 font-size-xxs" data-test="download-date">${publishedLabel} <@fmt.formatDate value=document.date.time pattern="MMMM yyyy"/></p>
                    <p class="my-0 font-size-xxs" data-test="download-description">${document.description?html}</p>
                </div>
            </div>
            <div class="align-self-center ml-auto px-3 pb-3<#if wide == 'true'> pb-md-0</#if>">
                <#if document.file.asset.length gt 1500000>
                    <#assign filesize>${document.file.asset.lengthMB?round}Mb</#assign>
                <#else>
                    <#assign filesize>${document.file.asset.lengthKB?round}Kb</#assign>
                </#if>
                <a download class="button button--icon-right<#if document.buttonStyle?? && document.buttonStyle == 'Secondary'> button--keyline</#if>" href="${downloadURL}" data-test="download-button" aria-label="${document.ariaLabel!} (${filesize})">${downloadLabel} (${filesize})<i class="icon icon-download"></i></a>
            </div>
        </div>
    </div>
</#macro>
