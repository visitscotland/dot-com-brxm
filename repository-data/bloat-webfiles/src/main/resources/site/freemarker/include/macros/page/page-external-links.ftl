<#macro pageExternalLinksList>
    <h5>${label("header.links", "links.title")?html}</h5>
    <ul class="external-links-list">
        <li>
            <a href="${label("header.links", "link1.link")?html}">${label("header.links", "link1.title")?html}</a>
        </li>
        <li>
            <a href="${label("header.links", "link2.link")?html}">${label("header.links", "link2.title")?html}</a>
        </li>
        <li>
            <a href="${label("header.links", "link3.link")?html}">${label("header.links", "link3.title")?html}</a>
        </li>
        <li>
            <a href="${label("header.links", "link4.link")?html}">${label("header.links", "link4.title")?html}</a>
        </li>
        <li>
            <a href="${label("header.links", "link5.link")?html}">${label("header.links", "link5.title")?html}</a>
        </li>
    </ul>
</#macro>
