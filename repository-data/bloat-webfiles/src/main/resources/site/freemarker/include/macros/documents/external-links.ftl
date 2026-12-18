<#macro documentExternalLinks document wrapperClass>
    <div class="<#if wrapperClass?has_content>${wrapperClass}</#if><#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <@editButton document/>

        <div class="container py-lg" data-test="external-links">
            <#if document.title??>
                <h2 data-test="external-links-title">${document.title?html}</h2>
            </#if>
            <#if document.introduction??>
                <p>${document.introduction?html}</p>
            </#if>
            <div class="external-links">
                <#list document.externalLinkBlocks as item>
                    <div class="external-links__card__content">
                        <#if item.title??>
                            <h3>${item.title?html}</h3>
                        </#if>

                        <#if item.url??>
                            <a href="${item.url}" class="external-links__card__content__link"><#if item.displayUrl?? && item.displayUrl?has_content>${item.displayUrl}<#else>${item.url}</#if></a>
                        </#if>

                        <#if item.description??>
                            <div class="truncated">
                                <p>
                                    ${limitText(item.description, 120)}
                                </p>
                            </div>
                        </#if>
                    </div>
                </#list>
            </div>
        </div>
    </div>
</#macro>
