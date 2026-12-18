<#macro reviewPageFields field>  
    <#if field.type == "textfield" ||
        field.type == "datefield" ||
        field.type == "dropdown" ||
        field.type == "textarea" ||
        field.type == "postcodefield" ||
        field.type == "fileuploadfield">
            <div class="<#if field.extraCssClass?has_content>${field.extraCssClass}</#if>">
                <div class="review-field" data-review-field-id="${field.formRelativeUniqueName}">
                    <p class="review-label"></p>
                    <p class="review-value"><span class="no-answer">N/A</span></p>
                </div>
            </div>
    <#elseif field.type == "checkboxgroup" ||
        field.type == "radiogroup">
            <div class="<#if field.extraCssClass?has_content>${field.extraCssClass}</#if>">
                <div class="review-field <#if field.type == 'checkboxgroup'>checkbox-group<#else>radio-group</#if>" data-review-field-id="${field.formRelativeUniqueName}">
                    <p class="review-label"></p>
                    <div class="row review-value">
                        <div class="col-12 col-sm-6 col-md-3 mb-3"><span class="no-answer">N/A</span></div>
                    </div>
                </div>
            </div>
    <#elseif field.type == "likert">
            <div class="<#if field.extraCssClass?has_content>${field.extraCssClass}</#if>">
                <div class="review-field likert-group" data-review-field-id="${field.formRelativeUniqueName}">
                    <p class="review-label"></p>
                    <div class="review-value"></div>
                </div>
            </div>
    <#elseif field.type == "dateandtimefield">
            <div class="<#if field.extraCssClass?has_content>${field.extraCssClass}</#if>">
                <div class="review-field datetime" data-review-field-id="${field.formRelativeUniqueName}">
                    <p class="review-label"></p>
                    <div class="review-value row">
                        <div class="col-12"><span class="no-answer">N/A</span></div>
                    </div>
                </div>
            </div>
    </#if>
</#macro>