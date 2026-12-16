<#macro reviewPageImgDesc fieldItem>
    <div class="row">
        <div class="col-4 col-sm-3">
            <#if fieldItem.customProperties?? && fieldItem.customProperties['url']??>
                <#assign imgUrl=fieldItem.customProperties['url']>
            </#if>
            <@hst.link var="gallery" path="/binaries/content/gallery/" />
            <img src="${gallery}/${imgUrl}" loading="lazy">
        </div>
        <div class="col-8 col-sm-9">
            <#list fieldItem.fields as fieldItemInGroup>
                <#if fieldItemInGroup.type == "simpletextfield">
                    <div class="eforms-text" id="${fieldItemInGroup.formRelativeUniqueName}">
                        <#if fieldItemInGroup.label??><h3 class="h5 ${fieldItemInGroup.styleClass!}">${fieldItemInGroup.label!?html}</h3></#if>
                        <#if fieldItemInGroup.hint??><p>${convertToHtml(fieldItemInGroup.hint!?html)}</p></#if>
                    </div>
                </#if>
            </#list>
        </div>
        <div class="col-12 mt-3">
            <#list fieldItem.fields as fieldItemInGroup>
                <#if fieldItemInGroup.type == "textfield">
                    <div class="<#if fieldItemInGroup.extraCssClass?has_content>${fieldItemInGroup.extraCssClass}</#if>">
                        <div class="review-field" data-review-field-id="${fieldItemInGroup.formRelativeUniqueName}">
                            <p class="review-label"></p>
                            <p class="review-value"><span class="no-answer">N/A</span></p>
                        </div>
                    </div>
                </#if>
            </#list>
        </div>
    </div>
</#macro>
