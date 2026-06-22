package in.org.rebit.pioneer.request.entity;

import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "request")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RequestEntity {

    @Id
    @Column(name = "request_id", nullable = false)
    private UUID requestId;

    @Column(name = "source_type", nullable = false, length = 30)
    private String sourceType;

    @Column(name = "sender_email")
    private String senderEmail;

    @Column(name = "raw_subject", length = 500)
    private String rawSubject;

    @Column(name = "raw_body", columnDefinition = "TEXT")
    private String rawBody;

    @Column(name = "customer_name")
    private String customerName;

    @Column(name = "customer_mobile", length = 20)
    private String customerMobile;

    @Column(name = "customer_email")
    private String customerEmail;

    @Column(name = "entity_name")
    private String entityName;

    @Column(name = "entity_type", length = 50)
    private String entityType;

    @Column(name = "complaint_category", length = 50)
    private String complaintCategory;

    @Column(name = "complaint_subject", length = 500)
    private String complaintSubject;

    @Column(name = "complaint_description", columnDefinition = "TEXT")
    private String complaintDescription;

    @Column(name = "summary", columnDefinition = "TEXT")
    private String summary;

    @Column(name = "reference_number", length = 100)
    private String referenceNumber;

    @Column(name = "incident_date")
    private LocalDate incidentDate;

    @Column(name = "request_decision", length = 50)
    private String requestDecision;

    @Column(name = "confidence_score", precision = 5, scale = 2)
    private BigDecimal confidenceScore;

    @Column(name = "missing_fields", columnDefinition = "TEXT")
    private String missingFields;

    @Column(name = "rejection_reason", columnDefinition = "TEXT")
    private String rejectionReason;

    @Column(name = "raw_llm_response", columnDefinition = "TEXT")
    private String rawLlmResponse;

    @Column(name = "request_status", nullable = false, length = 50)
    private String requestStatus;

    @Column(name = "agent_status", nullable = false, length = 50)
    private String agentStatus;

    @Column(name = "received_at")
    private LocalDateTime receivedAt;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;
}
