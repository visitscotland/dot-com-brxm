<#macro pageSummary document>
    <#if document.showSummary?? && document.showSummary == true || document.showReadTime?? && document.showReadTime == true>
        <div class="container">
            <div class="row content-article">
                <div class="col-12 col-lg-8">
                <#if document.showReadTime?? && document.showReadTime == true>
                    <p class="article-read-time"><span class="article-read-time__minutes">0</span> ${label("essentials.global", "read.time")?html}</p>
                </#if>
                <#if document.showSummary?? && document.showSummary == true>
                    <p class="article__summary"><strong>${label("essentials.global", "article.summary")?html}</strong> ${document.summary}</p>
                </#if>
                    <hr/>
                </div>
            </div>
        </div>
    </#if>
</#macro>
