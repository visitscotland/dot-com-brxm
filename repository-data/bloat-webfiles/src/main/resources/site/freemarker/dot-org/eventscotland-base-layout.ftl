<!DOCTYPE html>
<#include "../include/imports.ftl">
<html lang="en" data-version="${version}" class="no-js">
    <head>
        <#include "../include/partials/base-head.ftl">
    </head>

    <body>
        <#include "../include/partials/base-body-global.ftl">

        <main id="main" class="clearfix">
            <@hst.include ref="alert" />
            <@hst.include ref="banner"/>
            <@hst.include ref="breadcrumb"/>
            <@pageESBar />
            <@hst.include ref="main"/>
        </main>

        <#include "../include/partials/base-footer.ftl">
    </body>
</html>
