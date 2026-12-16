package com.visitscotland.hippo.org.validation;


import com.onehippo.cms7.eforms.hst.model.ErrorMessage;
import com.onehippo.cms7.eforms.hst.validation.rules.BaseRule;
import com.onehippo.cms7.eforms.hst.validation.rules.RuleType;

import java.util.Map;


public class DateAndTimePickerRule extends BaseRule {

    private static final String MESSAGE_KEY = "validation.message.date-and-time-picker";
    private DateParser dateParser;

    @Override
    public boolean validate(Map<String, String[]> map) {
        dateParser = new DateParser();
        return dateParser.validate(map);
    }

    @Override
    public RuleType getType() {
        return RuleType.CUSTOM_FIELD_VALIDATION_RULE;
    }

    @Override
    public ErrorMessage getMessage(String name, String label, String value) {
        return new ErrorMessage(MESSAGE_KEY, name, label, "Field " + label + " is invalid");
    }
}
