package in.org.rebit.pioneer.complaint.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "complaint_agent_analysis")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ComplaintAgentAnalysisEntity {

    @Id
    @Column(name = "analysis_id")
    private UUID analysisId;

    @Column(name = "complaint_id", nullable = false)
    private UUID complaintId;

    @Column(name = "model_name")
    private String modelName;

    @Column(name = "investigation_summary", columnDefinition = "TEXT")
    private String investigationSummary;

    @Column(name = "priority")
    private String priority;

    @Column(name = "department")
    private String department;

    @Column(name = "risk_level")
    private String riskLevel;

    @Column(name = "recommended_action", columnDefinition = "TEXT")
    private String recommendedAction;

    @Column(name = "officer_note", columnDefinition = "TEXT")
    private String officerNote;

    @Column(name = "next_status")
    private String nextStatus;

    @Column(name = "raw_response", columnDefinition = "TEXT")
    private String rawResponse;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;
}