package in.org.rebit.pioneer.complaint.dto;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

/**
 * Row shape returned by the paginated complaint list API.
 */
public record ComplaintSummaryDto(
        UUID complaintId,
        String complaintNumber,
        String customerName,
        String customerMobile,
        String customerEmail,
        String entityName,
        String entityType,
        String complaintCategory,
        String complaintSubject,
        String referenceNumber,
        LocalDate incidentDate,
        String complaintStatus,
        String agentStatus,
        LocalDateTime createdAt
) {
}