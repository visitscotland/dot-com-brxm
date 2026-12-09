package com.visitscotland.hippo.org.validator;

import org.onehippo.cms.services.validation.api.ValidationContext;
import org.onehippo.cms.services.validation.api.ValidationContextException;
import org.onehippo.cms.services.validation.api.Validator;
import org.onehippo.cms.services.validation.api.Violation;

import javax.jcr.Node;
import javax.jcr.RepositoryException;
import java.util.Optional;

/**
 * CMS Validator to check that either the Email or Telephone number is provided for contact cards.
 */

public class ContactValidator implements Validator<Node>   {
    static final String telephoneNumber = "bloat:personalnumber";
    static final String email = "bloat:email";

    @Override
    public Optional<Violation> validate(ValidationContext validationContext, Node node) {
        try {

            if (node.hasProperty(telephoneNumber) && node.hasProperty(email)
                && node.getProperty(telephoneNumber).getString().isEmpty()
                && node.getProperty(email).getString().isEmpty() ) {
                    return Optional.of(validationContext.createViolation());
                }

        } catch (RepositoryException e) {
           throw new ValidationContextException("Cannot read required property.");
        }
        return Optional.empty();
    }
}
