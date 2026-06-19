package in.org.rebit.pioneer.ai.entity;

import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "agent_decision_log")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AgentDecisionLogEntity {

    @Id
    @Column(name = "decision_id", nullable = false)
    private UUID decisionId;

    @Column(name = "request_id", nullable = false)
    private UUID requestId;

    @Column(name = "model_name", length = 100)
    private String modelName;

    @Column(name = "prompt_version", length = 50)
    private String promptVersion;

    @Column(name = "decision", length = 50)
    private String decision;

    @Column(name = "confidence_score", precision = 5, scale = 2)
    private BigDecimal confidenceScore;

    @Column(name = "raw_response", columnDefinition = "TEXT")
    private String rawResponse;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;
}
