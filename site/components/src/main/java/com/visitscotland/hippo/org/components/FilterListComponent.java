/*
 * JIRA to move filter classes and interfaces to a new package:
 * https://jira.visitscotland.com/browse/ORG-369
 */
package com.visitscotland.hippo.org.components;


import com.google.common.base.Strings;
import org.hippoecm.hst.content.beans.query.HstQuery;
import org.hippoecm.hst.content.beans.query.exceptions.FilterException;
import org.hippoecm.hst.content.beans.query.filter.BaseFilter;
import org.hippoecm.hst.content.beans.query.filter.Filter;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.component.HstResponse;
import org.hippoecm.hst.core.parameters.ParametersInfo;
import org.hippoecm.hst.util.SearchInputParsingUtils;
import org.onehippo.cms7.essentials.components.EssentialsListComponent;
import org.onehippo.cms7.essentials.components.info.EssentialsListComponentInfo;
import org.onehippo.cms7.essentials.components.info.EssentialsPageable;
import org.onehippo.cms7.essentials.components.utils.ComponentsUtils;
import org.onehippo.cms7.essentials.components.utils.SiteUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.List;


/**
 * If the URL query string defines a document type, that param will be used to
 * build the query and the document type in the Info interface will be ignored.
 */
@ParametersInfo(type = FilterListComponentInfo.class)
public class FilterListComponent extends EssentialsListComponent {

    static final String FILTER_PARAM_PAGE_SIZE = "pageSize";
    static final String FILTER_PARAM_PAGINATION = "pagination";

    /** @see SearchInputParsingUtils#parse(String, boolean) */
    private static final boolean ALLOW_SINGLE_NON_LEADING_WILDCARD_PER_TERM_IN_QUERY_SANITIZER = false;

    protected final Logger log = LoggerFactory.getLogger(FilterListComponent.class);


    /**
     * Calls getAnyParameter() and then 'sanitizes' the result to remove any
     * invalid characters or dangerous characters with the
     * 'allowSingleNonLeadingWildCardPerTerm' flag set to false.
     */
    public String getAndSanitizeAnyParam(HstRequest req, String param) {
        String value = getAnyParameter(req, param);
        return SearchInputParsingUtils.parse(value, ALLOW_SINGLE_NON_LEADING_WILDCARD_PER_TERM_IN_QUERY_SANITIZER);
    }


    /**
     * Inspired by EssentialsNewsComponent.
     */
    @Override
    public void doBeforeRender(HstRequest req, HstResponse resp) {
        ComponentsUtils.addCurrentDateStrings(req);

        EssentialsListComponentInfo paramInfo = getComponentParametersInfo(req);
        String documentTypes = paramInfo.getDocumentTypes();

        if (Strings.isNullOrEmpty(documentTypes)) {
            setEditMode(req);
            return;
        }

        super.doBeforeRender(req, resp);
    }


    @Override
    protected void contributeAndFilters(final List<BaseFilter> filters, final HstRequest request, final HstQuery query) throws FilterException {
        super.contributeAndFilters(filters, request, query);

        Collection<String> filterFields = parseAndValidateFilterFields(request);
        for (String field : filterFields) {
            addFieldToFilter(filters, request, query, field);
        }
    }


    @Override
    protected int getPageSize(HstRequest req, EssentialsPageable paramInfo) {
        String pageSizeStr = getAndSanitizeAnyParam(req, FILTER_PARAM_PAGE_SIZE);
        log.debug("Page size = '{}'", pageSizeStr);

        if (Strings.isNullOrEmpty(pageSizeStr)) {
            return super.getPageSize(req, paramInfo);
        }

        return Integer.parseInt(pageSizeStr.trim());
    }


    @Override
    protected boolean isShowPagination(HstRequest req, EssentialsPageable paramInfo) {
        String paginationStr = getAndSanitizeAnyParam(req, FILTER_PARAM_PAGINATION);
        log.debug("Pagination = '{}'", paginationStr);

        if (Strings.isNullOrEmpty(paginationStr)) {
            return super.isShowPagination(req, paramInfo);
        }

        return Boolean.parseBoolean(paginationStr);
    }


    /***
     * Multiple filters of the same type e.g. regions, are OR'd (union) rather
     * than AND'd (intersection).
     */
    private void addFieldToFilter(List<BaseFilter> filters, HstRequest req, HstQuery query, String field) throws FilterException {
        String fieldWithNamespace = getNamespaceWithColonOrEmptyStr(req) + field;
        log.debug("fieldWithNamespace: [{}].", fieldWithNamespace);

        String commaSeparatedReqParams = getAndSanitizeAnyParam(req, field);
        if (Strings.isNullOrEmpty(commaSeparatedReqParams)) {
            return;
        }

        List<String> reqParams = parseAndValidateRequestParams(commaSeparatedReqParams);
        if (reqParams.isEmpty()) {
            log.warn("No request params to add.");
            return;
        }

        Filter fieldFilter = query.createFilter();

        for (String rp : reqParams) {
            log.debug("fieldWithNamespace: [{}], requestParam: [{}].", fieldWithNamespace, rp);

            Filter subFilter = query.createFilter();
            subFilter.addEqualTo(fieldWithNamespace, rp);
            fieldFilter.addOrFilter(subFilter);
        }

        filters.add(fieldFilter);
    }


    private List<String> parseAndValidateRequestParams(String commaSeparatedReqParams) {
        String[] reqParams = SiteUtils.parseCommaSeparatedValue(commaSeparatedReqParams);

        if (reqParams.length == 0) {
            log.warn("No parsed request params to add.");
        }

        return Arrays.asList(reqParams);
    }


    private List<String> parseAndValidateFilterFields(HstRequest req) {
        FilterListComponentInfo info = getComponentParametersInfo(req);
        String allFilterFields = info.getFilterFields();

        if (Strings.isNullOrEmpty(allFilterFields)) {
            return Collections.emptyList();
        }

        String[] fields = SiteUtils.parseCommaSeparatedValue(allFilterFields);

        if (fields.length == 0) {
            log.debug("No parsed filter fields to apply.");
            return Collections.emptyList();
        }

        return Arrays.asList(fields);
    }


    private String getNamespaceWithColonOrEmptyStr(HstRequest req) {
        FilterListComponentInfo info = getComponentParametersInfo(req);
        if (info == null) {
            return "";
        }

        String namespace = info.getNamespace();
        if (Strings.isNullOrEmpty(namespace)) {
            return "";
        }

        if (!namespace.endsWith(":")) {
            namespace += ":";
        }

        return namespace;
    }

    /**
     * Reads a Boolean Parameter from the request and return the value as a boolean. If the query parameter
     * hasn't been a {@code false} value is returned
     *
     * @param request HstRequest Object
     * @param param query parameter key
     */
    protected boolean readBooleanParam(HstRequest request, String param){
        try {
            String travelTradeEvents = getAndSanitizeAnyParam(request, param);
            log.debug("{}: [{}].", param, travelTradeEvents);
            return Boolean.parseBoolean(travelTradeEvents);
        } catch (NullPointerException e) {
            log.debug("The parameter {} was couldn't be interpreted: {}", param, e.getMessage());
            return false;
        }
    }
}
