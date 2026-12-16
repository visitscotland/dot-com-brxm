package com.visitscotland.hippo.org.validation;

import com.onehippo.cms7.eforms.hst.model.ErrorMessage;
import com.onehippo.cms7.eforms.hst.validation.rules.BaseRule;
import com.onehippo.cms7.eforms.hst.validation.rules.RuleType;
import org.apache.commons.lang3.ArrayUtils;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.time.DateTimeException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
import java.util.Map;

public class CurrentOrFutureDateRule extends BaseRule {
    private static final Logger LOGGER = LoggerFactory.getLogger(CurrentOrFutureDateRule.class);
    private static final String MESSAGE_KEY = "validation.message.current-or-future-date";
    private static final String DATE_FORMAT = "dd/MM/yyyy";
    private static final DateTimeFormatter DATE_TIME_FORMATTER = DateTimeFormatter.ofPattern(DATE_FORMAT);

    @Override
    public boolean validate(Map<String, String[]> map) {

        if (map.isEmpty()) {
            return true;
        }

        String[] values = map.values().iterator().next();

        if (ArrayUtils.isEmpty(values)) {
            return true;
        }

        for (String value : values) {
            if (StringUtils.isBlank(value)) {
                continue;
            }

            try {
                DATE_TIME_FORMATTER.withLocale(Locale.UK);
                LocalDate startDate = LocalDate.parse(value, DATE_TIME_FORMATTER);
                if (!startDate.isLeapYear() && !startDate.format(DATE_TIME_FORMATTER).equals(value)) {
                    return false;
                }

                if (startDate.isBefore(LocalDate.now())) {
                    return false;
                }
            } catch (DateTimeException ex) {
                LOGGER.warn("Date is invalid. DateTimeException thrown when processing: " + value);
                return false;
            }
        }

        return true;
    }

    @Override
    public RuleType getType() {
        return RuleType.CUSTOM_PAGE_VALIDATION_RULE;
    }

    @Override
    public ErrorMessage getMessage(String name, String label, String value) {
        return new ErrorMessage(MESSAGE_KEY, name, label, "Field " + label + " is invalid");
    }
}
