package com.visitscotland.hippo.org.validation;

import com.onehippo.cms7.eforms.hst.model.ErrorMessage;
import com.onehippo.cms7.eforms.hst.validation.rules.BaseRule;
import com.onehippo.cms7.eforms.hst.validation.rules.RuleType;
import org.apache.commons.lang3.ArrayUtils;
import org.apache.commons.lang3.StringUtils;

import java.math.BigDecimal;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class PriceLimitRule extends BaseRule {
    private static final String PRICE_PATTERN = "^[-+]?\\d+(\\.\\d+)?$";
    private static final String MESSAGE_KEY = "validation.message.max-price";
    private static final BigDecimal MAX_PRICE = BigDecimal.valueOf(99999.99);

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

                Pattern pattern = Pattern.compile(PRICE_PATTERN);
                Matcher matcher = pattern.matcher(value);
                BigDecimal price = new BigDecimal(value);

                if ((matcher.matches() && price.compareTo(MAX_PRICE) > 0) || (matcher.matches() && price.compareTo(BigDecimal.ZERO) <= 0)) {
                    return false;
                }

            } catch (NumberFormatException ex) {
                return false;
            }
        }

        return true;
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
