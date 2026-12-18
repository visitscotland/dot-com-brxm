<#macro documentContentForm document>
    <div class="background-auto py-lg <#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <div class="container">
            <div class="content-form">
                <#if document.image??>
                    <@hst.link var="img" hippobean=document.image/>
                        <div class="content-form__image">
                            <img src="${img}" alt="${document.name?html}"/>
                        </div>
                </#if>
                <div class="content-form__form">
                    <@hst.include ref="form"/>
                </div>
            </div>
        </div>
    </div>
</#macro>
