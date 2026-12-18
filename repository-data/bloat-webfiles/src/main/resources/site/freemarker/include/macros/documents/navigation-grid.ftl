<#macro documentNavigationGrid document wrapperClass>
    <div class="<#if wrapperClass?has_content>${wrapperClass}</#if><#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <@editButton document/>
        <div class="navigation-grid">
            <div class="container py-lg">
                <#if document.title?? && document.title?has_content>
                    <div class="row">
                        <div class="col-12">
                            <h2 class="my-4" data-test="navigation-grid-heading">${document.title?html}</h2>
                        </div>
                    </div>
                </#if>
                <#if document.introduction?? && document.introduction?has_content>
                    <div class="row">
                        <div class="col-12 col-lg-7">
                            <p data-test="navigation-grid-introduction">${document.introduction?html}</p>
                        </div>
                    </div>
                </#if>
                <#if document.cardsContentBlock??>
                    <div class="cards cards--navigation-grid">
                        <@pageContentBlocks blocks = document.cardsContentBlock wrapper="no-wrapper" />
                    </div>
                </#if>
            </div>
        </div>
    </div>
</#macro>
