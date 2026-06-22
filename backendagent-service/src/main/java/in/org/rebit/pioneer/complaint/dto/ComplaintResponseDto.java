package in.org.rebit.pioneer.complaint.dto;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

public record ComplaintResponseDto(
        UUID complaintId,
        String complaintNumber,
        UUID requestId,
        String customerName,
        String customerMobile,
        String customerEmail,
        String entityName,
        String entityType,
        String complaintCategory,
        String complaintSubject,
        String complaintDescription,
        String summary,
        String referenceNumber,
        LocalDate incidentDate,
        String complaintStatus,
        String agentStatus,
        LocalDateTime createdAt
) {}
