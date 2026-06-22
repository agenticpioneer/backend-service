package in.org.rebit.pioneer.policy.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "policy_master")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PolicyMasterEntity {

    @Id
    @Column(name = "policy_id")
    private UUID policyId;

    @Column(name = "policy_code", nullable = false, unique = true, length = 100)
    private String policyCode;

    @Column(name = "policy_title", nullable = false, length = 300)
    private String policyTitle;

    @Column(name = "complaint_category", nullable = false, length = 50)
    private String complaintCategory;

    @Column(name = "department", nullable = false, length = 100)
    private String department;

    @Column(name = "policy_type", nullable = false, length = 50)
    private String policyType;

    @Column(name = "source_name", length = 300)
    private String sourceName;

    @Column(name = "effective_from")
    private LocalDate effectiveFrom;

    @Column(name = "summary", nullable = false, columnDefinition = "TEXT")
    private String summary;

    @Column(name = "policy_text", nullable = false, columnDefinition = "TEXT")
    private String policyText;

    @Column(name = "keywords", nullable = false, columnDefinition = "TEXT")
    private String keywords;

    @Column(name = "priority_weight")
    private Integer priorityWeight;

    @Column(name = "active")
    private Boolean active;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
}
