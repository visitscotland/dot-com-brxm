<#macro reviewPage formPages>    
    <h3>Review Your Answers</h3>
    <p>Please check and update your answers before submitting this form.</p>

    <#list formPages as page>
        <!-- Review page for each page in the form with update button -->
        <div class="reviewPage" data-page-id="page${page_index}">
            <fieldset name="group_prefix" data-eforms-group="" class="eforms-fieldgroup">
                <legend class="eforms-fieldgroupname">${page.label}</legend>

                <#list page.fields as fieldItem>
                    <#if fieldItem.type == "fieldgroup">
                        <!-- FIELD GROUPS - Displays form field groups differently to single fields -->
                        <#assign groupCssClassName = "eforms-fieldgroup">

                        <#if fieldItem.oneline>
                            <#assign groupCssClassName = "eforms-fieldgroup oneline">
                        </#if>

                        <#if fieldItem.fieldNamePrefix != "review_feature_group">
                            <#if fieldItem.fieldNamePrefix?contains("image_description")>
                                <!-- Create review field UI for image & description form group -->
                                <@reviewPageImgDesc fieldItem=fieldItem/>
                            <#else>
                                <fieldset name="${fieldItem.fieldNamePrefix!}" class="${groupCssClassName!}" data-eforms-group>
                                    <#if fieldItem.label?has_content>
                                        <legend class="eforms-fieldgroupname">${fieldItem.label}</legend>
                                    </#if>
                                    <#if fieldItem.oneline>
                                        <div class="form-row">
                                    </#if>
                                    <#list fieldItem.fields as fieldItemInGroup>
                                        <!-- Create review field UI for each field in the group-->
                                        <@reviewPageFields field=fieldItemInGroup/>
                                    </#list>
                                    <#if fieldItem.oneline>
                                        </div>
                                    </#if>
                                </fieldset>
                            </#if>
                        </#if>
                    <#else>
                        <!-- SINGLE FIELDS - review field UI for each single field -->
                        <@reviewPageFields field=fieldItem/>
                    </#if>
                </#list>

                <button type="button" data-page-index="${page_index}" name="updateButton" class="button button--keyline button--icon-right button--update">
                    Update <i class="icon icon-pencil-edit"></i>
                </button>
            </fieldset>
        </div>
    </#list>
</#macro>