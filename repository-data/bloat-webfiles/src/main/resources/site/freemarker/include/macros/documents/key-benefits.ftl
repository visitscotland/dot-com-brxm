<#macro documentKeyBenefits document wrapperClass source>
    <@hst.link var="link" hippobean=document/>
    <div class="<#if wrapperClass?has_content>${wrapperClass}</#if><#if document.background?? && document.background != 'auto'> ${bgColor(document.background)}</#if>" <#if document.anchorId?has_content>id="${formatAsId(document.anchorId)}"</#if>>
        <@editButton document/>
        <div class="container py-lg">
            <div class="row">
                <div class="col-12 <#if source != 'accordionItem'>col-lg-7</#if>">
                    <article class="has-edit-button" data-test="key-benefits-list" aria-label="${document.title}">

                        <#if document.title??>
                            <h3 class="my-4" data-test="key-benefits-list-heading">${document.title?html}</h3>
                        </#if>
                        <ul class="key-benefits-list">
                        <#list document.keyBenefitBlocks as item>
                            <li class="user-content key-benefits-list__item">
                                <i class="icon icon-tick-no-bg key-benefits-list__item__icon"></i>
                                <div class="key-benefits-list__item__text">
                                    <h4>${item.benefit?html}</h4>
                                    <@hst.html hippohtml=item.description/>
                                </div>
                            </li>
                        </#list>
                        </ul>
                    </article>
                </div>
            </div>
        </div>
    </div>
</#macro>
