package in.org.rebit.pioneer.portal.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;

import java.time.LocalDate;

public record PortalComplaintCreateRequest(

        @NotBlank(message = "Customer name is required")
        String customerName,

        @NotBlank(message = "Customer mobile is required")
        String customerMobile,

        @NotBlank(message = "Customer email is required")
        @Email(message = "Customer email must be valid")
        String customerEmail,

        @NotBlank(message = "Entity name is required")
        String entityName,

        String entityType,

        @NotBlank(message = "Complaint category is required")
        String complaintCategory,

        String complaintSubject,

        @NotBlank(message = "Complaint description is required")
        String complaintDescription,

        String referenceNumber,

        LocalDate incidentDate
) {
}