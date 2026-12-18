package com.visitscotland.hippo.org.validator;

import org.onehippo.cms.services.validation.api.ValidationContext;
import org.onehippo.cms.services.validation.api.ValidationContextException;
import org.onehippo.cms.services.validation.api.Validator;
import org.onehippo.cms.services.validation.api.Violation;

import javax.jcr.Node;
import javax.jcr.RepositoryException;
import java.util.Optional;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * CMS Validator to check for the presence of alternative text attributes for images added within the CKEditor.
 * The code will look for the images via a regex, check for the alt attribute and return a violation or not.
 */

public class AltTextValidator implements Validator<Node>   {
    private static final String altAttribute = "alt=";
    private static final String bodyPropertyName = "hippostd:content";
    private static final String imgRegex = "<img([\\w\\W]+?)/>";

    protected String bodyContent;

    @Override
    public Optional<Violation> validate(ValidationContext validationContext, Node body) {
        try {
            bodyContent = body.getProperty(bodyPropertyName).getString();
            Pattern pattern = Pattern.compile(imgRegex);
            Matcher matcher = pattern.matcher(bodyContent);

            while (matcher.find()) {
                String imgOccurence = matcher.group(0);
                if (!imgOccurence.contains(altAttribute)) {
                    return Optional.of(validationContext.createViolation());
                }
            }
        } catch (RepositoryException e) {
           throw new ValidationContextException("Cannot read required property.");
        }
        return Optional.empty();
    }
}
