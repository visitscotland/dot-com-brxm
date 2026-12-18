package com.visitscotland.hippo.org.validation;


import org.apache.commons.lang3.ArrayUtils;
import org.apache.commons.lang3.StringUtils;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeParseException;
import java.util.Map;


public class DateParser {

    public static final String START = "start";
    public static final String END = "end";
    public static final String START_TIME = "startTime";
    public static final String END_TIME = "endTime";
    private static final Logger LOGGER = LoggerFactory.getLogger(DateParser.class);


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

                LocalDate startDate = node.get(START) != null && node.get(START).isTextual() && !node.get(START).asText().isEmpty() ? LocalDate.parse(node.get(START).asText()) : null;
                LocalDate endDate = node.has(END) && node.get(END).isTextual() && !node.get(END).asText().isEmpty() ? LocalDate.parse(node.get(END).asText()) : null;

                LocalTime startTime = node.get(START_TIME) != null && node.get(START_TIME).isTextual() && !node.get(START_TIME).asText().isEmpty() ? LocalTime.parse(node.get(START_TIME).asText()) : null;
                LocalTime endTime = node.has(END_TIME) && node.get(END_TIME).isTextual() && !node.get(END_TIME).asText().isEmpty() ? LocalTime.parse(node.get(END_TIME).asText()) : null;

                if (startDate != null && endDate != null) {
                    if (startTime != null && endTime != null) {
                        LocalDateTime startDateTime = LocalDateTime.of(startDate, startTime);
                        LocalDateTime endDateTime = LocalDateTime.of(endDate, endTime);
                        return LocalDateTime.now().isBefore(startDateTime) && startDateTime.isBefore(endDateTime);
                    } else {
                        return startDate.isEqual(endDate) || startDate.isBefore(endDate);
                    }
                }

                return false;
            } catch (IOException | DateTimeParseException e) {
                LOGGER.error("Invalid date.", e);
                return false;
            }
        }

        return true;
    }

}
