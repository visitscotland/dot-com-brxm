<#macro documentCardList document wrapperClass>
  <#if document??>
  <div class="card-list <#if wrapperClass?has_content>${wrapperClass}</#if>" <#if document.anchorId?has_content> id="${formatAsId(document.anchorId)}"</#if>>
    <div class="container">
      <div class="card-list__content">
        <div class="card-list__header ">
          <h2>${document.title}</h2>
          <div class="col-12 col-lg-7">
            ${document.body}
          </div>
        </div>
            <#if document.cardItems??>
        <div class="card-list__body" >
        <#list document.cardItems as cardItem>
          <@documentCardItem document=cardItem />
        </#list>
        </div>
            </#if>
            </div>
      </div>
  </div>
  </#if>
</#macro>