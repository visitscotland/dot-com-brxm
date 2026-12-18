<#include "../include/imports.ftl">

<div class="site-footer" data-site-footer>
    <a data-back-to-top class="back-to-top" href="#top">
        <i class="icon icon-arrow-up"></i>
        <span class="sr-only">${label("essentials.global", "footer.backtotop")?html}</span>
    </a>
    <@hst.include ref="container" />
    <div class="container">
        <div class="row">
            <div class="col-sm-6 col-md-3 col-lg-6">
                <@hst.include ref="menu" />
            </div>
            <div class="col-sm-6 col-md-4 d-lg-none">
                <div class="site-footer-menu">
                    <@pageExternalLinksList />
                </div>
            </div>
            <div class="col-sm-12 col-md-5 col-lg-6 site-footer-icons">
                <div class="newsletter">
                    <@hst.include ref="signup" />
                </div>
                <#include "base-footer-icons.ftl">
            </div>
            <hr
                class="d-none d-lg-block"
                style="background: white; width: 100%"
            />
            <div class="col-sm-12 d-none d-lg-block">
                <div class="site-footer-menu">
                    <@pageExternalLinksList />
                </div>
            </div>
        </div>
    </div>
</div>

<div class="site-footer-base">
    <div class="container">
        <a class="site-logo site-logo--footer" href="<@hst.link siteMapItemRefId="root"/>" title="VisitScotland | Alba">
            <span class="sr-only">VisitScotland</span>
            <svg class="site-logo__large" width="553" height="100" viewBox="0 0 553 100">
                <use xlink:href="#svg-vs-logo" />
            </svg>
        </a>
        <small>&copy; ${.now?string('yyyy')} ${label("essentials.global", "footer.text")?html}</small>
    </div>
</div>
