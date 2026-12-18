package com.visitscotland.org.util;


import freemarker.template.Configuration;
import freemarker.template.TemplateModelException;
import org.hippoecm.hst.servlet.HstFreemarkerServlet;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import com.visitscotland.utils.info.About;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;


public class VSHstFreemarkerServlet extends HstFreemarkerServlet {

    private static final Logger LOG = LoggerFactory.getLogger(VSHstFreemarkerServlet.class);


    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        Configuration freemarkerConfig = super.getConfiguration();
        try {
            //Sets the version number as a Freemarker shared variable so it can be inserted all all pages.
            freemarkerConfig.setSharedVariable("version", About.getVersion() + " (" + About.getBuildNumber() + ")");
        } catch (TemplateModelException e) {
            LOG.error("Unable to set shared variables.", e);
        }
    }

}
