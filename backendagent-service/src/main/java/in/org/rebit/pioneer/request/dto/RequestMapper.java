package in.org.rebit.pioneer.request.dto;

import in.org.rebit.pioneer.request.entity.RequestEntity;

public final class RequestMapper {

    private RequestMapper() {
    }

    public static RequestResponseDto toDto(RequestEntity entity) {
        return new RequestResponseDto(
                entity.getRequestId(),
                entity.getSourceType(),
                entity.getSenderEmail(),
                entity.getRawSubject(),
                entity.getRawBody(),
                entity.getCustomerName(),
                entity.getCustomerMobile(),
                entity.getCustomerEmail(),
                entity.getEntityName(),
                entity.getEntityType(),
                entity.getComplaintCategory(),
                entity.getComplaintSubject(),
                entity.getComplaintDescription(),
                entity.getSummary(),
                entity.getReferenceNumber(),
                entity.getIncidentDate(),
                entity.getRequestDecision(),
                entity.getConfidenceScore(),
                entity.getMissingFields(),
                entity.getRejectionReason(),
                entity.getRawLlmResponse(),
                entity.getRequestStatus(),
                entity.getAgentStatus(),
                entity.getReceivedAt(),
                entity.getCreatedAt(),
                entity.getUpdatedAt()
        );
    }

    public static RequestSummaryDto toSummaryDto(RequestEntity entity) {
        return new RequestSummaryDto(
                entity.getRequestId(),
                entity.getSourceType(),
                entity.getSenderEmail(),
                entity.getCustomerName(),
                entity.getCustomerMobile(),
                entity.getCustomerEmail(),
                entity.getEntityName(),
                entity.getEntityType(),
                entity.getComplaintCategory(),
                entity.getComplaintSubject(),
                entity.getReferenceNumber(),
                entity.getIncidentDate(),
                entity.getRequestDecision(),
                entity.getRequestStatus(),
                entity.getAgentStatus(),
                entity.getCreatedAt()
        );
    }
}
