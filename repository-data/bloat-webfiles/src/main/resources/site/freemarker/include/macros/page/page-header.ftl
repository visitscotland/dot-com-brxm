<#macro pageHeader document>
    <header data-test="page-header">
        <#if document.date??>
            <div class="container pb-4">
                <div class="row">
                    <div class="col-12 col-lg-8">
                        <span class="text-primary font-weight-bold" data-test="page-header-articlepublished">${label('essentials.news','news.articlepublished')}</span> <span class="text-muted" data-test="page-header-date"><@fmt.formatDate value=document.date.time pattern="dd/MM/yyyy"/></span>
                        <hr>
                    </div>
                </div>
            </div>
        </#if>
    </header>
</#macro>
