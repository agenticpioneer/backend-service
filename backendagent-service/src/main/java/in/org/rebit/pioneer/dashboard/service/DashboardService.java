package in.org.rebit.pioneer.dashboard.service;

import in.org.rebit.pioneer.common.enums.ComplaintStatus;
import in.org.rebit.pioneer.common.enums.RequestStatus;
import in.org.rebit.pioneer.common.enums.SourceType;
import in.org.rebit.pioneer.complaint.repository.ComplaintRepository;
import in.org.rebit.pioneer.dashboard.dto.DashboardKpiResponse;
import in.org.rebit.pioneer.request.repository.RequestRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class DashboardService {

    private final RequestRepository requestRepository;
    private final ComplaintRepository complaintRepository;

    /**
     * Computes the KPI counters for the dashboard cards using count-only queries
     * (no rows are loaded into memory).
     */
    public DashboardKpiResponse getKpis() {
        log.info("Computing dashboard KPIs");

        LocalDateTime startOfToday = LocalDate.now().atStartOfDay();
        LocalDateTime startOfTomorrow = startOfToday.plusDays(1);

        long totalRequests = requestRepository.count();
        long totalComplaints = complaintRepository.count();
        long emailRequests = requestRepository.countBySourceType(SourceType.EMAIL.name());
        long portalRequests = requestRepository.countBySourceType(SourceType.PORTAL.name());
        long physicalRequests = requestRepository.countBySourceType(SourceType.PHYSICAL.name());
        long openComplaints = complaintRepository.countByComplaintStatus(ComplaintStatus.OPEN.name());
        // "Processed" = complaints that have reached a final state (resolved/closed).
        long processedComplaints = complaintRepository.countByComplaintStatusIn(
                List.of(ComplaintStatus.RESOLVED.name(), ComplaintStatus.CLOSED.name()));
        long rejectedRequests = requestRepository.countByRequestDecision(RequestStatus.REJECTED.name());
        long insufficientInformationRequests = requestRepository.countByRequestDecision(RequestStatus.INSUFFICIENT_INFORMATION.name());
        long validComplaintRequests = requestRepository.countByRequestDecision(RequestStatus.VALID_COMPLAINT.name());
        long todayRequests = requestRepository.countByCreatedAtBetween(startOfToday, startOfTomorrow);
        long todayComplaints = complaintRepository.countByCreatedAtBetween(startOfToday, startOfTomorrow);

        DashboardKpiResponse response = new DashboardKpiResponse(
                totalRequests, totalComplaints, emailRequests, portalRequests, physicalRequests,
                openComplaints, processedComplaints, rejectedRequests, insufficientInformationRequests,
                validComplaintRequests, todayRequests, todayComplaints
        );

        log.info("Dashboard KPIs computed. totalRequests={}, totalComplaints={}", totalRequests, totalComplaints);
        return response;
    }
}