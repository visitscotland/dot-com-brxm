<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.SimpleContent" -->
<#if document??>
    <div class="simple-content background-auto" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <div class="container py-lg">
            <div class="row">
                <div class="col-12 col-lg-7 user-content">
                    <h2 class="mb-3" data-test="simple-content-title">${document.title?html}</h2>
                </div>
            </div>
            <#if document.body??>
                <div class="row">
                    <div class="col-12 col-lg-7 user-content">
                        <div class="simple-content__body" data-test="simple-content-body">
                            <@hst.html hippohtml=document.body/>
                        </div>
                    </div>
                </div>
            </#if>
        </div>
    </div>
<#elseif editMode>
    <@editModeLabel title="Simple Content Component" />
</#if>
