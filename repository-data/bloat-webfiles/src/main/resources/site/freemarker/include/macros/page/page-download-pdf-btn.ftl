<#macro pageDownloadPdfBtn>
    <a data-open-download-pdf class="download-pdf-btn" class="btn btn-primary" data-toggle="modal" data-target="#downloadTimelineModal" data-test="open-download-pdf-modal" aria-label="Download Timeline">
        <i class="icon icon-pdf-download"></i>
        <span class="sr-only">${label("modal", "modal.open.download.btn")?html}</span>
    </a>
</#macro>