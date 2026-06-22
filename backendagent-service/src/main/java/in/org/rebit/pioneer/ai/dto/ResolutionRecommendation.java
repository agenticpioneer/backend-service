package in.org.rebit.pioneer.ai.dto;

import java.math.BigDecimal;
import java.util.List;

public record ResolutionRecommendation(
        String resolutionSummary,
        String resolutionText,
        String customerCommunication,
        Boolean compensationApplicable,
        String compensationNote,
        String finalStatus,
        BigDecimal confidenceScore,
        List<String> matchedPolicyCodes
) {
}
