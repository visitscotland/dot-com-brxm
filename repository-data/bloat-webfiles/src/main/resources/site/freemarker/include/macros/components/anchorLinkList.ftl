<#macro componentAnchorLinkList linkList>
    <div class="anchor-link-list">
        <h3>${label("anchor.link.list", "heading")?html}</h3>
        <ul class="anchor-link-list__list">
        <#list linkList as item>
            <li class="anchor-link-list__item">
                <a class="anchor-link-list__link" href="#${item.linkAnchorId}">${item.linkText}</a>
            </li>
        </#list>
        </ul>
    </div>
</#macro>
