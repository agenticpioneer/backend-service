package in.org.rebit.pioneer.dashboard.dto;

/**
 * KPI counters for the dashboard summary cards.
 */
public record DashboardKpiResponse(
        long totalRequests,
        long totalComplaints,
        long emailRequests,
        long portalRequests,
        long physicalRequests,
        long openComplaints,
        long processedComplaints,
        long rejectedRequests,
        long insufficientInformationRequests,
        long validComplaintRequests,
        long todayRequests,
        long todayComplaints
) {
}