<#--
    Macros
-->

<#-- Add script -->
<#macro requireScript path key>
    <#if path?has_content && key?has_content>
        <@hst.headContribution keyHint="${key}-script" category="htmlBodyEnd">
            <script src="<@hst.webfile path="${path}"/>"></script>
        </@hst.headContribution>
    </#if>
</#macro>

<#-- Add stylesheet -->
<#macro requireStyle path key>
    <#if path?has_content && key?has_content>
        <@hst.headContribution keyHint="${key}-style" category="htmlBodyEnd">
            <link rel="stylesheet" href="<@hst.webfile path="${path}"/>" />
        </@hst.headContribution>
    </#if>
</#macro>

<#-- Add module assets -->
<#macro requireModule key="" script="false" style="false">
    <#if key??>
        <#if script == "true">
            <@hst.headContribution keyHint="${key}-module-script" category="htmlBodyEnd">
                <script src="<@hst.webfile path="assets/dist/modules/${key}/${key}.bundle.js"/>"></script>
            </@hst.headContribution>
        </#if>
        <#if style == "true">
            <@hst.headContribution keyHint="${key}-module-style" category="htmlBodyEnd">
                <link rel="stylesheet" href="<@hst.webfile path="assets/dist/modules/${key}/${key}.css"/>" />
            </@hst.headContribution>
        </#if>
    </#if>
</#macro>

<#-- Convert text with line breaks to paragraphs -->
<#macro autoP text>
    <#assign matches = text?matches("(.+)", "r")>
    <#list matches as match>
        <p>${match}</p>
    </#list>
</#macro>

<#-- Convert text with character encoded line breaks to html line break elements-->
<#macro autoBr text>
    <#assign matches = text?matches("(.+)", "r")>
    <#list matches as match>
        ${match}<br/>
    </#list>
</#macro>

<#--  Edit Mode Label  -->
<#macro editModeLabel title>
    <#if editMode>
        <div class="edit-mode-label">
            <div class="edit-mode-label__inner">
                ${title} (click to edit)
            </div>
        </div>
    </#if>
</#macro>

<#-- Adds the edit button to the Freemarker template -->
<#-- Usage: <@editButton document/> -->
<#macro editButton document>
    <div class="has-edit-button">
        <@hst.manageContent hippobean=document/>
    </div>
</#macro>

<#--
    Functions
-->

<#--  More reliable method for including labels from resource bundles  -->
<#--  e.g. ${label("essentials.global", "footer.signup")?html} -->
<#function label bundle key>
    <@hst.setBundle basename="${bundle}"/>
    <@fmt.message var="message" key="${key}" />
    <#return message>
</#function>

<#--  Limit string to max length, but return the last whole word  -->
<#function limitText originalString limit suffix="&hellip;">
    <#if originalString?length gt limit>
        <#assign subString = originalString?substring(0,limit)>
        <#assign string>${subString?replace("[,.:;-]*\\s\\w*$", "", "r")}${suffix}</#assign>
        <#return string>
    <#else>
        <#assign string>${originalString?html}</#assign>
        <#return string>
    </#if>
</#function>

<#--  Convert encoded string to html  -->
<#function convertToHtml originalString>
    <#assign string>${originalString?replace("&gt;", ">")?replace("&lt;", "<")}</#assign>
    <#return string>
</#function>

<#--  Convert label string to valid format for id attribute  -->
<#function formatAsId originalString>
    <#assign string>${(originalString?uncap_first)?replace(" ", "_")}</#assign>
    <#return string>
</#function>

<#--  Remove HTML tags from string  -->
<#function removeHtmlTags originalString>
    <#assign string>${originalString?replace('<[^>]+>','','r')}</#assign>
    <#return string>
</#function>

<#--  Evaluate color name and return appropriate utility class  -->
<#function bgColor value>
    <#if value == "gray">
        <#assign string>bg-xxlight</#assign>
    <#elseif value == "white">
        <#assign string>bg-white</#assign>
    <#elseif value == "tartan">
        <#assign string>background-tartan</#assign>
    <#elseif value == "">
        <#assign string>bg-auto</#assign>
    <#else>
        <#return null>
    </#if>
    <#return string>
</#function>
