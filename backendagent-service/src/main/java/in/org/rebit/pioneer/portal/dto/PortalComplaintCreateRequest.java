package in.org.rebit.pioneer.portal.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;

import java.time.LocalDate;

/**
 * Payload for registering a complaint directly from the portal (no email, no AI).
 */
public record PortalComplaintCreateRequest(
        @NotBlank String customerName,
        @NotBlank String customerMobile,
        @NotBlank @Email String customerEmail,
        @NotBlank String entityName,
        String entityType,
        @NotBlank String complaintCategory,
        String complaintSubject,
        @NotBlank String complaintDescription,
        String referenceNumber,
        LocalDate incidentDate
) {
}