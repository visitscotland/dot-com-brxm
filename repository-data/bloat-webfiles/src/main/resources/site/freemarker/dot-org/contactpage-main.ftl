<#include "../include/imports.ftl">

<#-- @ftlvariable name="document" type="com.visitscotland.hippo.org.beans.Contact" -->
<#if document??>
  <@hst.link var="link" hippobean=document/>
  <article>
    <@editButton document/>
    <#if document.image??>
        <@hst.link var="img" hippobean=document.image/>
        <img src="${img}" alt="${document.name?html}" loading="lazy"/>
    </#if>
      <p>${document.name?html}</p>
      <p>${document.jobtitle?html}</p>
      <p>${document.department?html}</p>
      <p>${document.address?html}</p>
      <p>${document.personalnumber?html}</p>
      <p>${document.email?html}</p>
          <@hst.html hippohtml=document.biography/>
  </article>
</#if>
