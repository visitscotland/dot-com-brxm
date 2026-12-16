<#macro compoundQuote item source>
    <div class="container" data-test="content-block-quote">
        <div class="row mb-4">
            <div class="col-12<#if source != 'accordionItem'> col-lg-7</#if>">
                <blockquote class="content-quote">
                    <@autoP item.quote?html />
                    <footer>
                        <cite>
                            ${item.cite}
                        </cite>
                    </footer>
                </blockquote>
            </div>
        </div>
    </div>
</#macro>
