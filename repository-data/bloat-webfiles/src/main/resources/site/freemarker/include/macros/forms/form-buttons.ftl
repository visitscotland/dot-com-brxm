<#macro formPageButtons formButtons reviewForm>
     <div class="eforms-buttons<#if formButtons?size gt 1> multi-button</#if>">
        <#list form.buttons as button>
            <#if button.type == "previousbutton">
                <button id="previousPageButton" type="button" name="previousPageButton" class="button button--keyline button--icon-left button--previous ${button.styleClass!}" style="display: none">
                    <i class="icon icon-arrow-left"></i><#if button.value?has_content>${button.value}<#else>${button.name}</#if>
                </button>
            <#elseif button.type == "nextbutton">
                <button  id="nextPageButton" type="button" name="nextPageButton" class="button button--icon-right button--next ${button.styleClass!}" style="display: none">
                    <#if button.value?has_content>${button.value}<#else>${button.name}</#if><i class="icon icon-arrow-right"></i>
                </button>
            <#elseif button.type == "resetbutton">
                <input type="reset" name="${button.formRelativeUniqueName}" class="${button.styleClass!}" value="<#if button.value?has_content>${button.value}<#else>${button.name}</#if>" />
            <#elseif button.type == "submitbutton">
                <button id="submitButton" type="button" name="submitButton" class="button button--submit" disabled>
                    <span class="spinner-border spinner-border-sm" role="status" aria-hidden="true" style="display:none;"></span>
                    <#if button.value?has_content>${button.value}<#else>${button.name}</#if>
                </button>
            <#else>
                <input type="button" name="${button.formRelativeUniqueName}" class="button ${button.styleClass!}" value="<#if button.value?has_content>${button.value}<#else>${button.name}</#if>" />
            </#if>
        </#list>
    </div>
</#macro>
