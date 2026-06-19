package in.org.rebit.pioneer.common.util;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

@Slf4j
@Component
public class TextUtil {
    public String cleanEmailBody(String body) {
        log.debug("Cleaning email body");
        if (body == null) {
            return "";
        }
        return body
                .replaceAll("\\[([^\\]]+)]\\(mailto:[^)]+\\)", "$1")
                .replace("\u00A0", " ")
                .trim();
    }

    public String cleanJson(String response) {
        log.debug("Cleaning AI JSON response");
        if (response == null || response.isBlank()) {
            return "{}";
        }
        return response.replace("```json", "").replace("```", "").trim();
    }

    public boolean hasText(String value) {
        return value != null && !value.trim().isEmpty();
    }
}
