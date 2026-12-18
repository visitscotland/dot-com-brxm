<#macro documentCardItem document>
    <#if document??>
    <div class="card-item">
    <#if document.icon??>
      <div class="card-item__icon">
        <img src="<@hst.link hippobean=document.icon />" alt="">
      </div>
    </#if>
      <h3>${document.title}</h3>
      <@hst.html hippohtml=document.body/>
    </div>
    </#if>
</#macro>
