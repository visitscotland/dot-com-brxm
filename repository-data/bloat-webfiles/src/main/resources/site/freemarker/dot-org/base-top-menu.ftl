<#include "../include/imports.ftl">

<#-- @ftlvariable name="menu" type="org.hippoecm.hst.core.sitemenu.HstSiteMenu" -->
<#-- @ftlvariable name="editMode" type="java.lang.Boolean"-->
<div class="site-header">
    <div class="site-header__container">
        <a class="site-logo site-logo--header" href="<@hst.link siteMapItemRefId="root"/>" title="${label("site.header", "logo.title")?html}">

            <svg class="site-logo__large" width="553" height="100" viewBox="0 0 553 100" focusable="false">
                <use xlink:href="#svg-vs-logo"/>
            </svg>
        </a>

        <button class="button-menu d-xl-none" data-btn-menu="#mobile-nav" data-main-nav-toggle="main-nav--show" data-btn-menu-toggle-class="button-menu--active" data-test="mobile-nav-menu-button" aria-label="main menu" aria-expanded="false">
            <span class="d-none d-sm-inline-block pr-1">${label("site.header", "button.menu")?html}</span>
            <span class="hamburger hamburger--squeeze _is-active"><span class="hamburger-box"><span class="hamburger-inner"></span></span></span>
        </button>

        <#if menu??>
        <#-- Standard navigation -->
        <nav class="d-none d-xl-block" aria-label="Main menu">
            <#if menu.siteMenuItems??>
                <div id="main-nav-bar" class="d-none d-xl-block main-nav-bar" data-test-main-nav>
                    <div class="main-nav" id="main-nav">
                        <ul class="main-nav__list" data-main-nav role="menu">
                            <#list menu.siteMenuItems as item>
                                <#if item.hstLink?? || !item.externalLink??>
                                    <#if item.hstLink??>
                                        <#assign href><@hst.link link=item.hstLink/></#assign>
                                    <#elseif item.externalLink??>
                                        <#assign href>${item.externalLink?replace("\"", "")}</#assign>
                                    </#if>

                                    <#if item.childMenuItems?has_content>
                                    <#-- Menu has second level -->
                                        <li class="main-nav__item main-nav__item--with-children" data-main-nav-hover='main-nav__item--hover' id="test-main-nav-${item?counter}" role="menuitem">
                                        <#-- Top level - link item -->
                                            <button class="main-nav__link btn" data-main-navigation-toggle>
                                                ${item.name?html}
                                                <i class="icon icon-nav-arrow-down"></i>
                                            </button>
                                            <div class="second-nav">
                                                <div class="second-nav__item second-nav__primary">
                                                    <a class="second-nav__link" href="${href}" data-main-navigation-toggle>
                                                        ${item.name?html}
                                                    </a>
                                                </div>
                                                <ul class="second-nav__list">
                                                    <#list item.childMenuItems as secondLevel>
                                                    <#-- Second level -->
                                                        <li class="second-nav__item">
                                                            <#if secondLevel.hstLink??>
                                                                <#assign secondLevelHref><@hst.link link=secondLevel.hstLink/></#assign>
                                                            <#elseif secondLevel.externalLink??>
                                                                <#assign secondLevelHref>${secondLevel.externalLink?replace("\"", "")}</#assign>
                                                            </#if>
                                                            <#if !secondLevelHref?? || secondLevel.selected>
                                                            <#-- Second level - non-link menu item (i.e. heading only) or is current page -->
                                                                <span class="second-nav__link">${secondLevel.name?html}</span>
                                                            <#else>
                                                            <#-- Second level - link menu item -->
                                                                <a href="${secondLevelHref}" class="second-nav__link">${secondLevel.name?html}</a>
                                                            </#if>
                                                            <#if secondLevel.childMenuItems?has_content>
                                                            <#-- Menu has third level -->
                                                                <div class="third-nav">
                                                                    <ul class="third-nav__list">
                                                                        <#list secondLevel.childMenuItems as thirdLevel>
                                                                            <#if thirdLevel.hstLink??>
                                                                                <#assign thirdLevelHref><@hst.link link=thirdLevel.hstLink/></#assign>
                                                                            <#elseif thirdLevel.externalLink??>
                                                                                <#assign thirdLevelHref>${thirdLevel.externalLink?replace("\"", "")}</#assign>
                                                                            </#if>
                                                                            <#if thirdLevel.selected>
                                                                            <#-- Third level - currently selected page -->
                                                                                <li class="third-nav__item">
                                                                                    <a href="${thirdLevelHref}" class="third-nav__link">${thirdLevel.name?html}</a>
                                                                                </li>
                                                                            <#elseif thirdLevelHref??>
                                                                            <#-- Third level - link menu item (non-links not shown at bottom level -->
                                                                                <li class="third-nav__item">
                                                                                    <a href="${thirdLevelHref}" class="third-nav__link">${thirdLevel.name?html}</a>
                                                                                </li>
                                                                            </#if>
                                                                        </#list>
                                                                    </ul>
                                                                </div>
                                                            </#if>
                                                        </li>
                                                    </#list>
                                                    <#if item?counter == 3 && item.name?lower_case?contains("event")>
                                                    <li class="second-nav__item second-nav__item--promo">
                                                        <@hst.link var="eventsLink" path="/events"/>
                                                        <a href="${eventsLink}">
                                                            <div class="promo-content">
                                                                <div class="promo-content__logo">
                                                                    <svg class="es-bar__logo" width="570.6" height="84.6" viewBox="0 0 570.6 84.6">
                                                                        <use xlink:href="#svg-es-logo"/>
                                                                    </svg>
                                                                </div>
                                                                <div class="promo-content__cta">
                                                                    <p class="cta__text">${label("events", "events.promo.panel")?html}</p>
                                                                    <i class="icon icon-arrow-right"></i>
                                                                </div>
                                                            </div>
                                                        </a>
                                                    </li>
                                                    </#if>
                                                </ul>
                                            </div>
                                        </li>
                                    <#else>
                                    <#-- Top level menu only -->
                                        <#if  item.selected>
                                        <#-- Top level menu item represents this page -->
                                            <li class="main-nav__item" data-main-nav-hover="main-nav__item--hover" id="test-main-nav-${item?counter}" role="menuitem">
                                                 <a class="main-nav__link" href="${href}">
                                                    ${item.name?html}
                                                </a>
                                            </li>
                                        <#else>
                                        <#-- Top level menu - link item -->
                                            <li class="main-nav__item" data-main-nav-hover="main-nav__item--hover" id="test-main-nav-${item?counter}" role="menuitem">
                                                <a class="main-nav__link" href="${href}">
                                                    ${item.name?html}
                                                </a>
                                            </li>
                                        </#if>
                                    </#if>
                                </#if>
                            </#list>
                        </ul>
                    </div>
                </div>
            </#if>
            <@hst.cmseditmenu menu=menu/>
        </nav>
        </#if>
        <button id="main-nav-bar__search-show" class="main-nav-bar__search-show" data-toggle-search="navbar-search--show" data-test="main-nav-search-show-button">
            <span class="sr-only">${label("essentials.searchbox", "searchbox.submitbutton")?html}</span><i class="icon icon-search"></i>
        </button>
        <form id="main-nav-bar__search-form" class="main-nav-bar__search-form d-none d-xl-block" role="search" aria-label="Site search" data-test="main-nav-search-form">
            <div class="main-nav-bar__search-form__row">
                <label for="query" class="sr-only">Search</label>
                <input class="main-nav-bar__search-form__row__input" type="text" placeholder="Search" name="query" autocomplete="off" id="query" />
                <button aria-label="Close" class="sr-only" type="submit" tabindex="-1">${label("essentials.searchbox", "searchbox.submitbutton")?html}</button>
                <button id="main-nav-bar__search-hide" class="main-nav-bar__search-form__row__button"><span class="sr-only">${label("essentials.searchbox", "searchbox.close")?html}</span><i class="icon icon-cross"></i></button>
            </div>
        </form>
    </div>
</div>



<#--Mobile navigation -->
<div class="d-xl-none">
    <#if menu??>
        <nav aria-label="Main menu mobile">
            <#if menu.siteMenuItems??>
                <div class="mobile-nav-bar">
                    <div class="main-nav" id="mobile-nav" data-test-mobile-nav>
                        <form class="mobile-nav-bar__search" role="search" aria-label="Mobile search search" action="<@hst.link siteMapItemRefId="search" />" method="get" data-test="mobile-nav-search-form">
                            <div class="mobile-nav-bar__search__row">
                                <label for="query-mobile" class="sr-only">Search</label>
                                <input class="mobile-nav-bar__search__row__input" type="text" placeholder="Search" name="query" id="query-mobile" />
                                <button class="mobile-nav-bar__search__row__button" type="submit"><span class="sr-only">${label("essentials.searchbox", "searchbox.submitbutton")?html}</span><i class="icon icon-search"></i></button>
                            </div>
                        </form>
                        <ul class="main-nav__list">
                            <#list menu.siteMenuItems as item>
                                <#if item.hstLink?? || !item.externalLink??>
                                    <#if item.hstLink??>
                                        <#assign href><@hst.link link=item.hstLink/></#assign>
                                    <#elseif item.externalLink??>
                                        <#assign href>${item.externalLink?replace("\"", "")}</#assign>
                                    </#if>

                                    <#if item.childMenuItems?has_content>
                                    <#-- Menu has second level -->
                                        <li class="main-nav__item  main-nav__item--with-children">
                                        <#-- Top level - link item -->
                                            <#--  <a class="main-nav__link" href="${href}" data-mobile-navigation-toggle="second-nav--show" data-nav-arrow-toggle data-test-mobile-main-toggle>  -->
                                            <a class="main-nav__link <#if item.selected> main-nav__link--active</#if>" href="#mobile-second-nav-${item?counter}" data-mobile-navigation-toggle="second-nav--show" data-nav-arrow-toggle data-test-mobile-main-toggle aria-expanded="false">
                                                ${item.name?html}
                                                <i class="icon icon-chevron-down"></i>
                                            </a>
                                            <div class="second-nav" id="mobile-second-nav-${item?counter}">
                                                <ul class="second-nav__list">
                                                    <li class="second-nav__item">
                                                        <#if item.selected>
                                                         <a class="second-nav__link second-nav__link--active" href="${href}"> ${item.name?html} ${label("site.header", "secondlink.home")?html}</a>
                                                         <#else>
                                                         <a class="second-nav__link" href="${href}"> ${item.name?html} ${label("site.header", "secondlink.home")?html}</a>
                                                         </#if>
                                                    </li>
                                                    <#list item.childMenuItems as secondLevel>

                                                    <#-- Second level -->
                                                        <li class="second-nav__item">
                                                                <#if secondLevel.hstLink??>
                                                                    <#assign secondLevelHref><@hst.link link=secondLevel.hstLink/></#assign>
                                                                <#elseif secondLevel.externalLink??>
                                                                    <#assign secondLevelHref>${secondLevel.externalLink?replace("\"", "")}</#assign>
                                                                </#if>
                                                                <#if secondLevel.childMenuItems?has_content>
                                                                <a class="second-nav__link <#if secondLevel.selected> second-nav__link--active</#if>" href="#mobile-third-nav-${item?counter}${secondLevel?counter}" data-mobile-navigation-toggle="third-nav--show"
                                                                       data-test-mobile-second-toggle>${secondLevel.name?html}<i class="icon icon-chevron-down"></i></a>
                                                                <#-- Menu has third level -->
                                                                    <div class="third-nav" id="mobile-third-nav-${item?counter}${secondLevel?counter}">
                                                                        <ul class="third-nav__list">
                                                                            <li class="third-nav__item">
                                                                                <#if secondLevel.selected>
                                                                                    <a href="${secondLevelHref}" class="third-nav__link third-nav__link--active">${secondLevel.name?html}</a>
                                                                                    <#else>
                                                                                    <a href="${secondLevelHref}" class="third-nav__link">${secondLevel.name?html}</a>
                                                                                </#if>
                                                                            </li>
                                                                            <#list secondLevel.childMenuItems as thirdLevel>
                                                                                <#if thirdLevel.hstLink??>
                                                                                    <#assign thirdLevelHref><@hst.link link=thirdLevel.hstLink/></#assign>
                                                                                <#elseif thirdLevel.externalLink??>
                                                                                    <#assign thirdLevelHref>${thirdLevel.externalLink?replace("\"", "")}</#assign>
                                                                                </#if>
                                                                                <#if thirdLevel.selected>
                                                                                <#-- Third level - currently selected page -->
                                                                                    <li class="third-nav__item">
                                                                                        <#--  <span class="third-nav__link" data-test-third-nav>${thirdLevel.name?html}</span>  -->
                                                                                         <a href="${thirdLevelHref}" class="third-nav__link third-nav__link--active" data-test-third-nav>${thirdLevel.name?html}</a>
                                                                                    </li>

                                                                                <#elseif thirdLevelHref??>
                                                                                <#-- Third level - link menu item (non-links not shown at bottom level -->
                                                                                    <li class="third-nav__item">
                                                                                        <a href="${thirdLevelHref}" class="third-nav__link" data-test-third-nav>${thirdLevel.name?html}</a>
                                                                                    </li>
                                                                                </#if>
                                                                            </#list>
                                                                        </ul>
                                                                    </div>
                                                                 <#else>
                                                                    <a class="second-nav__link <#if secondLevel.selected> second-nav__link--active</#if>" href="${secondLevelHref}">${secondLevel.name?html}</a>
                                                                </#if>
                                                        </li>
                                                    </#list>
                                                </ul>
                                            </div>
                                        </li>
                                    <#else>
                                    <#-- Top level menu only -->
                                        <#if item.selected>
                                        <#-- Top level menu item represents this page -->
                                            <li class="main-nav__item">
                                               <a class="main-nav__link main-nav__link--active" href="${href}" >
                                                    ${item.name?html}
                                                </a>
                                            </li>
                                        <#else>
                                        <#-- Top level menu - link item -->
                                            <li class="main-nav__item">
                                                <a class="main-nav__link" href="${href}" >
                                                    ${item.name?html}
                                                </a>
                                            </li>
                                        </#if>
                                    </#if>
                                </#if>
                            </#list>
                        </ul>
                    </div>
                </div>
            </#if>
        </nav>
    </#if>
</div>
