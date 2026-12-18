package com.visitscotland.org.brxm;

import org.hippoecm.hst.container.RequestContextProvider;
import org.hippoecm.hst.content.beans.ObjectBeanManagerException;
import org.hippoecm.hst.content.beans.query.HstQueryResult;
import org.hippoecm.hst.content.beans.query.exceptions.QueryException;
import org.hippoecm.hst.content.beans.standard.HippoBean;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import javax.jcr.Node;
import javax.jcr.NodeIterator;
import javax.jcr.RepositoryException;
import java.util.ArrayList;
import java.util.List;

@Component
public class HippoUtils {

    private static final Logger LOGGER = LoggerFactory.getLogger(HippoUtils.class.getName());
    public static final String DOCUMENT_TYPE = "jcr:primaryType";

    /**
     *
     * @param folder
     * @param allowedTypes
     * @return
     * @param <T>
     */
    public <T> List<T> getDocumentsInFolder(Node folder, Class<T> expectedClass, String... allowedTypes) {

        //Get the list of sibling nodes
        final NodeIterator it;
        final List<T> documents = new ArrayList<>();

        try {
            it = folder.getNodes();
        } catch (RepositoryException e) {
            logError("Error trying to connect to the repository", folder, e);
            return documents;
        }

        while (it.hasNext()) {
            Node jcrNode = it.nextNode();
            try {
                if (jcrNode.getNodes().getSize() > 0) {
                    String primaryType = jcrNode.getNodes().nextNode().getProperty(DOCUMENT_TYPE).getString();
                    for (String type : allowedTypes) {
                        if (type.equals(primaryType)) {
                            Object hippoBean = getDocumentFromNode(jcrNode);

                            //The document is added if the type matches
                            if (hippoBean != null) {
                                documents.add((T) hippoBean);
                            }
                            break;
                        }
                    }
                }
            } catch (QueryException | RepositoryException | NullPointerException | ObjectBeanManagerException e) {
                logError("The following cannot be accessed", folder, e);
            }
        }
        return documents;
    }

    /**
     * Return a HippoBean from the Node
     */
    public <T extends HippoBean> T getDocumentFromNode(Node jcrNode) throws QueryException, ObjectBeanManagerException {
        HstQueryResult result = RequestContextProvider.get().getQueryManager().createQuery(jcrNode).execute();

        if (result.getSize() > 0){
            HippoBean bean = result.getHippoBeans().nextHippoBean();
            return (T) bean.getObjectConverter().getObject(bean.getNode());
        }

        return null;
    }

    private void logError(String message, Node node, Exception e) {
        String logMessage;
        try {
            logMessage = message + " : " + node.getPath();
        } catch (RepositoryException e1) {
            logMessage = message + ". A nested exception happened while trying to access to the node ";
        }
        LOGGER.error(logMessage, e);
    }
}
