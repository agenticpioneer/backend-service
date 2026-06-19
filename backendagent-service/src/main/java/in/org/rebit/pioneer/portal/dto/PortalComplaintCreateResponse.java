package in.org.rebit.pioneer.portal.dto;

import java.util.UUID;

/**
 * Response returned after a complaint is registered from the portal.
 */
public record PortalComplaintCreateResponse(
        UUID complaintId,
        String complaintNumber,
        UUID requestId,
        String complaintStatus,
        String message
) {
}