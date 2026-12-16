<#include "../include/imports.ftl">

<@hst.setBundle basename="essentials.searchbox"/>
<div class="background-auto py-3">
    <div class="container my-5" data-test-navbar-search>
        <form role="search" action="<@hst.link siteMapItemRefId="search"/>" method="get">
            <div class="row justify-content-center">
                <div class="col-12 col-lg-8">
                    <label class="h2" for="siteHeaderSearch" data-test="search-title">${label("essentials.searchbox", "searchbox.label")?html}</label>
                    <div class="search__header__input-box">
                        <input type="text" class="search__header__input-box__input search__header__input-box__input--border" id="siteHeaderSearch" data-test="search-input" name="query" placeholder="${label("essentials.searchbox", "searchbox.placeholder")?html}" required>
                        <button type="submit" class="btn btn-primary search__header__input-box__button" data-test="search-button"><span class="sr-only">${label("essentials.searchbox", "searchbox.submitbutton")?html}</span><i class="icon icon-search"></i></button>
                    </div>
                </div>
            </div>
        </form>
    </div>
</div>
