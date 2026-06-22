package in.org.rebit.pioneer.request.dto;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

public record RequestResponseDto(
        UUID requestId,
        String sourceType,
        String senderEmail,
        String rawSubject,
        String rawBody,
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
        String requestDecision,
        BigDecimal confidenceScore,
        String missingFields,
        String rejectionReason,
        String rawLlmResponse,
        String requestStatus,
        String agentStatus,
        LocalDateTime receivedAt,
        LocalDateTime createdAt,
        LocalDateTime updatedAt
) {}
