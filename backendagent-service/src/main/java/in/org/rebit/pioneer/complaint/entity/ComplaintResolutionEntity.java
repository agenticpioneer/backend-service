package in.org.rebit.pioneer.complaint.entity;

import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "complaint_resolution")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ComplaintResolutionEntity {

    @Id
    @Column(name = "resolution_id")
    private UUID resolutionId;

    @Column(name = "complaint_id", nullable = false)
    private UUID complaintId;

    @Column(name = "analysis_id")
    private UUID analysisId;

    @Column(name = "model_name")
    private String modelName;

    @Column(name = "matched_policy_codes", columnDefinition = "TEXT")
    private String matchedPolicyCodes;

    @Column(name = "resolution_summary", columnDefinition = "TEXT")
    private String resolutionSummary;

    @Column(name = "resolution_text", columnDefinition = "TEXT")
    private String resolutionText;

    @Column(name = "customer_communication", columnDefinition = "TEXT")
    private String customerCommunication;

    @Column(name = "compensation_applicable")
    private Boolean compensationApplicable;

    @Column(name = "compensation_note", columnDefinition = "TEXT")
    private String compensationNote;

    @Column(name = "final_status", length = 50)
    private String finalStatus;

    @Column(name = "confidence_score", precision = 5, scale = 2)
    private BigDecimal confidenceScore;

    @Column(name = "raw_response", columnDefinition = "TEXT")
    private String rawResponse;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;
}
