<#macro pageDownloadPdfModal document>
    <@requireModule key="vs-modal" script="true" style="true"/>

    <#assign downloadURL><@hst.link hippobean=document.download /></#assign>

    <#if document.download.asset.length gt 1500000>
        <#assign filesize>${document.download.asset.lengthMB?round}Mb</#assign>
    <#else/>
        <#assign filesize>${document.download.asset.lengthKB?round}Kb</#assign>
    </#if>

    <vs-modal
        button-aria-label="${label("modal", "modal.open.download.btn")?html}"
        button-class="download-pdf-btn btn btn-primary"
        data-target="#downloadTimelineModal"
        data-test="open-download-pdf-modal"
        modal-type="download"
    >
        <template slot="button-content">
            <i class="icon icon-pdf-download"></i>
            <span class="sr-only">${label("modal", "modal.open.download.btn")?html}</span>
        </template>

        <template slot="modal-content">
            <div class="background-auto-wrapper">
                <div class="modal-item download-timeline-modal" id="downloadTimelineModal" tabindex="-1" aria-labelledby="downloadTimelineModalTitle" aria-hidden="true" data-test="download-timeline-modal">

                    <div class="modal-item__body text-center">
                        <i class="icon icon-pdf-icon"></i>
                        <p>${label("modal", "modal.download.pdf.text")?html}</p>
                        <h4>${label("modal", "modal.download.pdf.name")?html}</h4>
                    </div>

                    <div class="modal-item__footer text-center">
                        <a download class="button button--icon-right" href="${downloadURL}" data-test="download-pdf-btn" data-download-pdf-btn>
                            ${label("modal", "modal.download.pdf.btn")?html} (${filesize})<i class="icon icon-download"></i>
                        </a>
                    </div>
                </div>
            </div>
        </template>
    </vs-modal>
</#macro>
