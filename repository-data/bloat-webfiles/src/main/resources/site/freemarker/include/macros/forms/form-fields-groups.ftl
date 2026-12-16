<#macro formFieldsGroups fieldItem isBregForm>
    <#assign groupCssClassName = "eforms-fieldgroup">

    <#if fieldItem.oneline>
        <#assign groupCssClassName = "eforms-fieldgroup oneline">
    </#if>

    <#if fieldItem.fieldNamePrefix != "review_feature_group">
        <#if fieldItem.fieldNamePrefix?contains("image_description")>
			<fieldset name="${fieldItem.fieldNamePrefix!}">
				<div class="row" data-eforms-validate-type="group" data-eforms-group>
					<div class="col-4 col-sm-3">
						<#if fieldItem.customProperties?? && fieldItem.customProperties['url']??>
							<#assign imgUrl=fieldItem.customProperties['url']>
						</#if>
						<@hst.link var="gallery" path="/binaries/content/gallery/" />
						<#if imgUrl??>
							<img src="${gallery}/${imgUrl}" loading="lazy">
						</#if>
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
                        <div class="row">
                            <#list fieldItem.fields as fieldItemInGroup>
                                <#if fieldItemInGroup.type == "textfield">
                                    <div class="eforms-field form-group ${fieldItemInGroup.extraCssClass!}">
                                        <label class="label ref font-weight-bold" for="${fieldItemInGroup.formRelativeUniqueName}">${fieldItemInGroup.label!?html}<span class="eforms-req">${fieldItemInGroup.requiredMarker!?html}</span></label>
                                        <#if fieldItemInGroup.hint?has_content><p class="text-muted mt-0">${convertToHtml(fieldItemInGroup.hint!?html)}</p></#if>
                                        <div class="eforms-field__input">
                                            <input type="text" id="${fieldItemInGroup.formRelativeUniqueName}" v-model="${fieldItemInGroup.formRelativeUniqueName}" name="${fieldItemInGroup.formRelativeUniqueName}" class="form-control" value="${fieldItemInGroup.value!}"
                                                <#if (fieldItemInGroup.length > 0)>size="${fieldItemInGroup.length}"</#if> <#if (fieldItemInGroup.maxLength > 0)>maxlength="${fieldItemInGroup.maxLength?c}"</#if>
                                                <#if fieldItemInGroup.mandatory == true>required</#if>
                                            />
                                            <span class="error-icon alert-icon no-print"></span>
                                            <span class="error-icon tick-icon no-print"></span>
                                        </div>
                                    </div>
                                </#if>
                            </#list>
                            <ul class="eforms-error-list fieldgroup" data-eforms-validation-errors></ul>
                        </div>
					</div>
				</div>
			</fieldset>
        <#else>
            <fieldset name="${fieldItem.fieldNamePrefix!}" class="${groupCssClassName!}" data-eforms-group>
                <#if fieldItem.label?has_content>
                    <legend class="eforms-fieldgroupname">${fieldItem.label}</legend>
                </#if>
                <#if fieldItem.oneline>
                    <div class="form-row">
                </#if>
                <#list fieldItem.fields as fieldItemInGroup>
                    <@fieldRenderer.renderField field=fieldItemInGroup validationType="group" isBregForm = isBregForm />
                </#list>
                <#if fieldItem.hint??>
                    <p class="text-muted mt-0">${field.hint!?html}</p>
                </#if>
                <#if fieldItem.oneline>
                    </div>
                </#if>
                    <ul class="eforms-error-list fieldgroup" data-eforms-validation-errors></ul>
            </fieldset>
        </#if>
    </#if>
</#macro>
