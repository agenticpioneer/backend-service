package in.org.rebit.pioneer.complaint.dto;

import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;

public final class ComplaintMapper {

    private ComplaintMapper() {
    }

    public static ComplaintResponseDto toDto(ComplaintEntity entity) {
        return new ComplaintResponseDto(
                entity.getComplaintId(),
                entity.getComplaintNumber(),
                entity.getRequestId(),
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
                entity.getComplaintStatus(),
                entity.getAgentStatus(),
                entity.getCreatedAt()
        );
    }

    public static ComplaintSummaryDto toSummaryDto(ComplaintEntity entity) {
        return new ComplaintSummaryDto(
                entity.getComplaintId(),
                entity.getComplaintNumber(),
                entity.getCustomerName(),
                entity.getCustomerMobile(),
                entity.getCustomerEmail(),
                entity.getEntityName(),
                entity.getEntityType(),
                entity.getComplaintCategory(),
                entity.getComplaintSubject(),
                entity.getReferenceNumber(),
                entity.getIncidentDate(),
                entity.getComplaintStatus(),
                entity.getAgentStatus(),
                entity.getCreatedAt()
        );
    }
}
