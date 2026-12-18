<#include "../include/imports.ftl">
<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.Download" -->
<#-- @ftlvariable name="pageable" type="org.onehippo.cms7.essentials.components.paging.Pageable" -->

<#if pageable?? && pageable.items?has_content>
    <@editButton document/>

    <div class="background-auto" data-test="download-link-picker">
        <div class="py-lg container">
            <div class="row">
                <div class="col-12 col-lg-8">
                    <#list pageable.items as item>
                        <div class="my-4">
                            <@documentDownload document=item wide="true" />
                        </div>
                    </#list>
                </div>
            </div>
        </div>
    </div>
<#elseif editMode>
    <@editModeLabel title="Download Link Picker Component" />
</#if>
