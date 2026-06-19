package in.org.rebit.pioneer.ai.dto;

import java.math.BigDecimal;
import java.util.List;

public record ClassificationInfo(
        String requestDecision,
        BigDecimal confidenceScore,
        List<String> missingFields,
        String rejectionReason
) {}
