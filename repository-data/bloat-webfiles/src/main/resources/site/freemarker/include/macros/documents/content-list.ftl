<#macro documentContentList document wrapperClass>
    <@hst.link var="link" hippobean=document/>
    <div class="<#if wrapperClass?has_content>${wrapperClass}</#if><#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <@editButton document/>

        <div class="container py-lg">
            <div class="row">
                <div class="col-12 col-lg-8">
                    <article class="has-edit-button" data-test="content-list" aria-label="${document.title}">
                        <#if document.title??>
                            <h2 class="my-4" data-test="content-list-heading">${document.title?html}</h2>
                        </#if>
                        <ul class="content-list">
                        <#list document.contentListBlocks as item>
                            <li class="content-list__item">
                                <div class="row">
                                    <div class="col-12 col-sm-3">
                                        <#if item.image??>
                                            <div class="content-list__item__image">
                                                <@hst.link var="itemImage" hippobean=item.image.sm/>
                                                <img src="${itemImage}" alt="" loading="lazy">
                                            </div>
                                        </#if>
                                    </div>
                                    <div class="col-12 col-sm-9">
                                        <div class="user-content content-list__item__text">
                                            <h3>${item.heading?html}</h3>
                                            <@hst.html hippohtml=item.description/>
                                        </div>
                                    </div>
                                    <#if item.include?has_content>
                                        <div class="col-12 col-sm-9 offset-sm-3 mt-4 mb-5">
                                            <@documentDownload document=item.include wide="true" />
                                        </div>
                                    </#if>
                                </li>
                        </#list>
                        </ul>
                    </article>
                </div>
            </div>
        </div>
    </div>
</#macro>
