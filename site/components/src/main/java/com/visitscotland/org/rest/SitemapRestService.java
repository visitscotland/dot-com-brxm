package com.visitscotland.org.rest;


import com.visitscotland.brxm.utils.VsException;
import com.visitscotland.hippo.org.beans.StandardArticle;
import com.visitscotland.org.model.sitemap.SitemapEntry;
import com.visitscotland.org.util.ProjectDocumentUtils;
import org.hippoecm.hst.configuration.hosting.Mount;
import org.hippoecm.hst.container.RequestContextProvider;
import org.hippoecm.hst.content.beans.query.HstQuery;
import org.hippoecm.hst.content.beans.query.HstQueryManager;
import org.hippoecm.hst.content.beans.query.HstQueryResult;
import org.hippoecm.hst.content.beans.query.exceptions.QueryException;
import org.hippoecm.hst.content.beans.query.filter.Filter;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.hippoecm.hst.content.beans.standard.HippoBeanIterator;
import org.hippoecm.hst.core.component.HstRequest;
import org.hippoecm.hst.core.request.HstRequestContext;
import org.hippoecm.hst.jaxrs.services.AbstractResource;
import org.hippoecm.hst.util.PathUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.jcr.Node;
import javax.jcr.RepositoryException;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.Context;
import jakarta.ws.rs.core.Response;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

/**
 * Note: These endpoint don't use Spring but JAX-RS for mapping to the main application
 * <a href="https://en.wikipedia.org/wiki/Jakarta_RESTful_Web_Services#Implementations">...</a>
 */
@Path("/sitemap/")
public class SitemapRestService extends AbstractResource {
    private static final Logger logger = LoggerFactory.getLogger(SitemapRestService.class);

    public static final String STATE = "hippostd:state";
    public static final String PUBLISHED = "published";
    public static final String STATE_SUMMARY = "hippostd:stateSummary";
    public static final String LIVE = "live";
    public static final String LAST_MODIFICATION_DATE = "hippostdpubwf:lastModificationDate";

    private static final String[] DOCUMENT_TYPES = {
        "bloat:newsdocument",
        "bloat:eventsdocument",
        "bloat:TravelTradeEvent",
        "bloat:standardarticle",
        "bloat:fundingProgramme",
        "bloat:timeline"
        // Note: This last two items were extracted from standardpage-main.ftl, but they don't seem to be in use
//        "bloat:Contact",
//        "bloat:twoColumnArticle"
    };
    public static final String ROOT_CHANNEL = "hst:root";
    public static final String INCLUDE = "bloat:document";

    @GET
    @Path("/")
    @Produces()
    public Response health() {
        return Response.ok().entity("status OK!").build();
    }

    @GET
    @Path("/pages/")
    @Produces("application/json")
    public Response fragment(@Context HstRequest request) {
        try {
            return Response.ok().entity(getPages())
                    .build();
        } catch (VsException e){
            return Response.serverError().build();
        }
    }


    private List<SitemapEntry> getPages(){
        List<SitemapEntry> entries = new ArrayList<>();
        try {
            HippoBeanIterator iterator = findAllPages();

            while (iterator.hasNext()){
                SitemapEntry entry = getSitemapEntry(iterator.nextHippoBean());
                if (entry.getUrl() != null) {
                    entries.add(entry);
                }
            }

        } catch (RepositoryException | QueryException e) {
            logger.error("Unexpected error happened while querying the repository: {}", e.getMessage(), e);
            throw new RuntimeException(e);
        }

        return entries;
    }

    private final static int MAX_ENTRIES = 50_000;

    private HippoBeanIterator findAllPages() throws RepositoryException, QueryException {
        HstRequestContext requestContext = RequestContextProvider.get();
        HstQueryManager hstQueryManager =
                getHstQueryManager(requestContext.getSession(),
                        requestContext);

        String mountContentPath = getMountForChannel(ROOT_CHANNEL).getContentPath();
        Node mountContentNode = requestContext.getSession().getRootNode()
                .getNode(PathUtils.normalizePath(mountContentPath));
        HstQuery hstQuery = hstQueryManager.createQuery(mountContentNode, DOCUMENT_TYPES);
        Filter filter = hstQuery.createFilter();
        // Only documents of published type (green)
        filter.addEqualTo(STATE, PUBLISHED);
        // Only documents that are actually live and (opposing to those taken offline)
        filter.addEqualTo(STATE_SUMMARY, LIVE);
        hstQuery.setFilter(filter);
        hstQuery.setLimit(MAX_ENTRIES);

        HstQueryResult result = hstQuery.execute();

        if (result.getTotalSize() > MAX_ENTRIES){
            // If this error occurs consider splitting up the sitemap in different files.
            logger.warn("There are too many pages indexed for one file The sitemap will only include the first 50,000 found");
        }

        return result.getHippoBeans();
    }

    private SitemapEntry getSitemapEntry(HippoBean page) throws RepositoryException {
        SitemapEntry entry = new SitemapEntry();
        entry.setUrl(getUrl(page));

        entry.setLastModification(getLastModification(page));

        return entry;
    }



    private String getUrl(HippoBean page) {
        if (page.getName().equals("content")) {
            return RequestContextProvider.get().getHstLinkCreator().create(page.getNode(), getMountForChannel(ROOT_CHANNEL))
                    .toUrlForm(RequestContextProvider.get(), true);
        } else {
            logger.info("The following document cannot be rendered as a page: {}", page.getPath());
            return null;
        }
    }
    private Date getLastModification(HippoBean page) throws RepositoryException {
        // Set Last Mod
        Calendar lastMod = page.getNode().getProperty(LAST_MODIFICATION_DATE).getDate();
        new ProjectDocumentUtils().getContentBlock(page);
        if (page instanceof StandardArticle) {
            for (HippoBean doc : ((StandardArticle)page).getMainArticleBlocks()) {
                if (doc.getNode().getName().equals(INCLUDE)) {
                    Calendar childMod = doc.getNode().getProperty(LAST_MODIFICATION_DATE).getDate();
                    if (childMod.after(lastMod)) {
                        lastMod = childMod;
                    }
                }
            }
        }
        return lastMod.getTime();
    }

    /**
     * TODO Move to Utils
     */
    public Mount getMountForChannel(String channel){
        HstRequestContext context = RequestContextProvider.get();
        String currentHost = context.getVirtualHost().getHostGroupName();

        for (Mount mount : context.getVirtualHost().getVirtualHosts().getMountsByHostGroup(currentHost)) {
            if (mount.getParent() == null){
                if (channel.equals("hst:root")){
                    return mount;
                }
            } else if (channel.equals(mount.getName())){
                return mount;
            }
        }
        logger.warn("The mount point for the channel {} was not located. Defaulting to English", channel);
        throw new VsException("The requested channel was not found");
    }
}
