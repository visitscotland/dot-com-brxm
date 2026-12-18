<#macro pageShare>
    <ul class="share__list" data-test="share">
        <#assign link>
            <@hst.link fullyQualified=true />
        </#assign>
        <li class="share__list__text" aria-hidden="true">
            ${label("essentials.global", "share.text")?html}
        </li>
        <li class="share__list__link share__list__link--email">
            <a href="mailto:?Subject=${link}" title="${label("essentials.global ", "share.email")?html}" class="button button--keyline email">
                <i class="icon icon-email"></i>
            </a>
        </li>
        <li class="share__list__link share__list__link--twitter">
            <@fmt.message key="share.twitter" var="twitter" />
            <a href="https://twitter.com/intent/tweet?url=${link}" title="${label("essentials.global", "share.twitter")?html}" class="button button--keyline twitter">
                <i class="icon icon-x"></i>
            </a>
        </li>
        <li class="share__list__link share__list__link--facebook">
            <@fmt.message key="share.facebook" var="facebook" />
            <a href="https://www.facebook.com/sharer/sharer.php?u=${link}" title="${label("essentials.global", "share.facebook")?html}" class="button button--keyline facebook">
                <i class="icon icon-facebook"></i>
            </a>
        </li>
        <li class="share__list__link share__list__link--linkedin">
            <@fmt.message key="share.linkedin" var="linkedin" />
            <a href="https://www.linkedin.com/shareArticle?url=${link}" title="${label("essentials.global", "share.linkedin")?html}" class="button button--keyline linkedin">
                <i class="icon icon-linkedin"></i>
            </a>
        </li>
    </ul>
</#macro>
