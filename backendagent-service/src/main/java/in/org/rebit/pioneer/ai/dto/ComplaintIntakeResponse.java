package in.org.rebit.pioneer.ai.dto;

public record ComplaintIntakeResponse(
        CustomerInfo customerInfo,
        EntityInfo entityInfo,
        ComplaintInfo complaintInfo,
        ClassificationInfo classificationInfo
) {}
