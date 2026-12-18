<#macro componentListItemFunding document>
    <article class="card card--funded" data-test="page-funded" aria-label="${document.title}">
        <@hst.link var="link" hippobean=document/>
        <div class="card__link js-clickProxy">
            <div class="card__link__image">
                <#if document.icon??>
                    <@hst.link var="fundingIcon" hippobean=document.icon/>
                    <img width="360" height="240" src="${fundingIcon}" alt="" loading="lazy"/>
                </#if>
            </div>

            <h3 class="card__link__title">
                <a href="${link}">
                    ${limitText(document.title, 90)}
                </a>
            </h3>

            <div class="card__link__intro flex-grow-all mb-4">
                <#assign readMoreText>
                    <span class="read-more-text">
                        ${label("funding", "programme.cards.read.more")}
                    </span>
                </#assign>

                ${limitText(removeHtmlTags(document.introduction), 130, '... ' + readMoreText)}
            </div>

            <div class="card__link__deadline">
                <#if document.allYearRound>
                    ${label("funding", "all.year.round")}
                <#else>
                    <#if document.validDeadlineDates?? &&  document.validDeadlineDates?has_content>
                        <#assign deadline = document.validDeadlineDates?first>
                        <#assign format_deadline><@fmt.formatDate value=deadline.time pattern="MMMM y" /></#assign>
                         ${label("funding", "programme.cards.deadline")} ${format_deadline}
                    <#else>
                        ${label("funding", "closed.for.applications")}
                    </#if>
                </#if>
            </div>
        </div>
    </article>
</#macro>
