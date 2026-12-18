package com.visitscotland.hippo.org.validation;


import com.onehippo.cms7.eforms.hst.model.ErrorMessage;
import com.onehippo.cms7.eforms.hst.validation.rules.BaseRule;
import com.onehippo.cms7.eforms.hst.validation.rules.RuleType;
import org.apache.commons.lang3.ArrayUtils;
import org.apache.commons.lang3.StringUtils;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.time.DateTimeException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Map;


public class CurrentOrPastDateRule extends BaseRule {
    private static final Logger LOGGER = LoggerFactory.getLogger(CurrentOrPastDateRule.class);
    private static final String MESSAGE_KEY = "validation.message.current-or-past-date";
    private static final String DATE_FORMAT = "dd/MM/yyyy";
    private static final DateTimeFormatter DTF = DateTimeFormatter.ofPattern(DATE_FORMAT);
    public static final String START = "start";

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
                return true;
            }

            ObjectMapper objectMapper = new ObjectMapper();
            JsonNode node;

            try {
                node = objectMapper.readTree(value);

                LocalDate startDate = node.get(START) != null && node.get(START).isTextual() && !node.get(START).asText().isEmpty() ? LocalDate.parse(node.get(START).asText()) : LocalDate.parse(value, DTF);

                if (startDate.isAfter(LocalDate.now())) {
                    return false;
                }
            } catch (DateTimeException | IOException ex) {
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
