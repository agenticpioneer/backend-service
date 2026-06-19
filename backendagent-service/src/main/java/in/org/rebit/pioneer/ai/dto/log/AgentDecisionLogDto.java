package in.org.rebit.pioneer.ai.dto.log;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

public record AgentDecisionLogDto(
        UUID decisionId,
        UUID requestId,
        String modelName,
        String promptVersion,
        String decision,
        BigDecimal confidenceScore,
        String rawResponse,
        LocalDateTime createdAt
) {}
