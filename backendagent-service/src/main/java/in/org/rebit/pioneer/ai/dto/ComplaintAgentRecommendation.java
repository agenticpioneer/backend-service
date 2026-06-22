package in.org.rebit.pioneer.ai.dto;

public record ComplaintAgentRecommendation(
        String investigationSummary,
        String priority,
        String department,
        String riskLevel,
        String recommendedAction,
        String officerNote,
        String nextStatus
) {
}