<#-- @ftlvariable name="pageable" type="org.onehippo.cms7.essentials.components.paging.Pageable" -->
<#if pageable??>
    <@hst.setBundle basename="essentials.pagination"/>
    <@fmt.message key="page.previous" var="previous"/>
    <@fmt.message key="page.next" var="next"/>

    <#if pageable.totalPages gt 1>
    <div class="vs-pagination mt-3">
        <nav aria-disabled="false" aria-label="Pagination">
            <ul class="pagination b-pagination justify-content-center">

            <#--  Previous button  -->
            <@hst.renderURL var="pageUrlPrevious">
                <@hst.param name="page" value="${pageable.previousPage?replace(',','')}"/>
                <@hst.param name="pageSize" value="${pageable.pageSize}"/>
            </@hst.renderURL>
            <#if (pageable.currentPage != 1 && pageable.previous)>
                <li class="page-item">
                    <a aria-label="Go to previous page" href="${pageUrlPrevious}" target="_self" class="page-link">
                        <i class="icon icon-arrow-left"></i><span class="responsive-label">${previous?html}</span>
                    </a>
                </li>
            <#else>
                <li class="page-item disabled" aria-hidden="true">
                    <span aria-label="Go to previous page" aria-disabled="true" class="page-link">
                        <i class="icon icon-arrow-left"></i><span class="responsive-label">${previous?html}</span>
                    </span>
                </li>
            </#if>

            <#--  Display all numbers when there is less than eight pages  -->
            <#if (pageable.totalPages lt 8)>
                <#list pageable.pageNumbersArray as pageNr>
                    <@hst.renderURL var="pageUrl">
                        <@hst.param name="page" value="pageNr"/>
                        <@hst.param name="pageSize" value="${pageable.pageSize}"/>
                    </@hst.renderURL>
                    <li class="page-item <#if pageable.currentPage == pageNr> active</#if>">
                        <a aria-label="Go to page ${pageNr}" href="${pageUrl}" target="_self" <#if pageable.currentPage == pageNr> aria-current="page"</#if> class="page-link">${pageNr}</a>
                    </li>
                </#list>
            <#else>
                <#--  Show the full range of pages, using ellipsis for breaks in the numbers.  -->
                <#--  Page number 1  -->
                <#assign pn1 = 1 />

                <#--  Page number 2  -->
                <#if pageable.currentPage lt 5>
                    <#assign pn2 = 2 />
                <#else>
                    <#assign pn2 = '...' />
                </#if>

                <#--  Page number 3  -->
                <#if pageable.currentPage lt 5>
                    <#assign pn3 = 3 />
                <#elseif pageable.currentPage gt (pageable.totalPages - 4)>
                    <#assign pn3 = pageable.totalPages - 4 />
                <#else>
                    <#assign pn3 = pageable.currentPage - 1 />
                </#if>

                <#--  Page number 4  -->
                <#assign pn4 = pn3 + 1 />

                <#--  Page number 5  -->
                <#assign pn5 = pn4 + 1 />

                <#--  Page number 6  -->
                <#if pageable.currentPage gte (pageable.totalPages - 3)>
                    <#assign pn6 = pageable.totalPages - 1 />
                <#else>
                    <#assign pn6 = '...' />
                </#if>

                <#--  Page number 7  -->
                <#assign pn7 = pageable.totalPages />

                <#assign pageNumbers = [pn1, pn2, pn3, pn4, pn5, pn6, pn7] />

                <#list pageNumbers as pageNumber>
                    <#if pageNumber?is_number>
                        <@hst.renderURL var="pageUrl">
                            <@hst.param name="page" value ="${pageNumber?replace(',','')}" />
                            <@hst.param name="pageSize" value="${pageable.pageSize}"/>
                        </@hst.renderURL>
                        <li class="page-item <#if pageable.currentPage == pageNumber> active</#if>">
                            <a aria-label="Go to page ${pageNumber}" href="${pageUrl}" target="_self" <#if pageable.currentPage == pageNumber> aria-current="page"</#if> class="page-link">${pageNumber}</a>
                        </li>
                    <#else>
                        <li role="separator" class="page-item disabled" aria-hidden="true">
                            <span class="page-link">
                                <span class="responsive-label">...</span>
                            </span>
                        </li>
                    </#if>
                </#list>
            </#if>

            <#--  Next button  -->
            <@hst.renderURL var="pageUrlNext">
                <@hst.param name="page" value="${pageable.nextPage?replace(',','')}"/>
                <@hst.param name="pageSize" value="${pageable.pageSize}"/>
            </@hst.renderURL>
            <#if pageable.currentPage != pageable.totalPages && pageable.next>
                <li class="page-item">
                    <a aria-label="Go to next page" href="${pageUrlNext}" target="_self" class="page-link">
                        <i class="icon icon-arrow-right"></i><span class="responsive-label">${next?html}</span>
                    </a>
                </li>
                <#else>
                <li class="page-item disabled" >
                    <span aria-label="Go to next page" aria-disabled="true" class="page-link">
                        <i class="icon icon-arrow-right"></i><span class="responsive-label">${next?html}</span>
                    </span>
                </li>
            </#if>
            </ul>
        </nav>
    </div>
    </#if>
</#if>
