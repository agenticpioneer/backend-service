package in.org.rebit.pioneer.complaint.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "complaint")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ComplaintEntity {

    @Id
    @Column(name = "complaint_id", nullable = false)
    private UUID complaintId;

    @Column(name = "complaint_number", nullable = false, unique = true, length = 60)
    private String complaintNumber;

    @Column(name = "request_id", nullable = false)
    private UUID requestId;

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

    @Column(name = "complaint_status", nullable = false, length = 50)
    private String complaintStatus;

    @Column(name = "agent_status", nullable = false, length = 50)
    private String agentStatus;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;
}
