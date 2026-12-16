<#include "../include/imports.ftl">
<#-- @ftlvariable name="document" type="org.hippoecm.hst.content.beans.standard.HippoDocument" -->
<#-- @ftlvariable name="pageable" type="org.onehippo.cms7.essentials.components.paging.Pageable" -->
<#if pageable?? && pageable.items?has_content>
    <div class="masonry background-tartan py-lg" data-test="masonry-links">
        <div class="container">
            <h2 class="pb-4" data-test="masonry-links-heading">You might be interested in…</h2>
             <div class="cards cards--masonry">
                <#list pageable.items as item>
                    <@hst.link var="link" hippobean=item />
                    <div class="card card--masonry-link">
                        <div class="card__link js-clickProxy">
                            <div class="card__link__image" data-test="component-card-image">
                                <div class="card__link__image__background lazyload" <#if item.image??>data-bg="<@hst.link hippobean=item.image.md />"</#if>></div>
                                <div class="card__link__image__overlay"></div>
                            </div>
                            <div class="card__link__content">
                                 <#if item.title?? && item.title?length gt 0>
                                    <h3 class="card__link__content__title">
                                        <a  href="${link}">
                                            ${limitText(item.title?html, 90)}
                                        </a>
                                    </h3>
                                </#if>
                                 <#if item.summary?? && item.summary?length gt 0>
                                    <p class="card__link__content__summary">
                                        ${limitText(item.summary, 150)}
                                    </p>
                                </#if>
                            </div>
                        </div>
                    </div>
                </#list>
            </div>
        </div>
    </div>
</#if>
