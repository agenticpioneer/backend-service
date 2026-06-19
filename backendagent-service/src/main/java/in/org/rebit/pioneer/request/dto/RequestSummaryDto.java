package in.org.rebit.pioneer.request.dto;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

/**
 * Row shape returned by the paginated request list API.
 */
public record RequestSummaryDto(
        UUID requestId,
        String sourceType,
        String senderEmail,
        String customerName,
        String customerMobile,
        String customerEmail,
        String entityName,
        String entityType,
        String complaintCategory,
        String complaintSubject,
        String referenceNumber,
        LocalDate incidentDate,
        String requestDecision,
        String requestStatus,
        String agentStatus,
        LocalDateTime createdAt
) {
}