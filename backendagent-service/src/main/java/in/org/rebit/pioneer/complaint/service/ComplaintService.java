package in.org.rebit.pioneer.complaint.service;

import in.org.rebit.pioneer.common.enums.AgentStatus;
import in.org.rebit.pioneer.common.enums.ComplaintStatus;
import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;
import in.org.rebit.pioneer.complaint.repository.ComplaintRepository;
import in.org.rebit.pioneer.request.entity.RequestEntity;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
public class ComplaintService {

    private final ComplaintRepository complaintRepository;

    /**
     * Creates a complaint for a request that has been through the AI agent review
     * (email intake flow). Status is REGISTERED/COMPLETED, matching existing behaviour.
     */
    @Transactional
    public ComplaintEntity createComplaint(RequestEntity request) {
        return buildAndSaveComplaint(request, ComplaintStatus.REGISTERED, AgentStatus.COMPLETED);
    }

    /**
     * Creates a complaint directly from a portal-submitted request, bypassing the AI
     * agent. Status is OPEN/REGISTERED, as required for portal-originated complaints.
     */
    @Transactional
    public ComplaintEntity createPortalComplaint(RequestEntity request) {
        return buildAndSaveComplaint(request, ComplaintStatus.OPEN, AgentStatus.REGISTERED);
    }

    private ComplaintEntity buildAndSaveComplaint(RequestEntity request, ComplaintStatus complaintStatus, AgentStatus agentStatus) {
        log.info("Creating complaint for requestId={}, complaintStatus={}", request.getRequestId(), complaintStatus);
        String complaintNumber = generateComplaintNumber();
        ComplaintEntity complaint = ComplaintEntity.builder()
                .complaintId(UUID.randomUUID())
                .complaintNumber(complaintNumber)
                .requestId(request.getRequestId())
                .customerName(request.getCustomerName())
                .customerMobile(request.getCustomerMobile())
                .customerEmail(request.getCustomerEmail())
                .entityName(request.getEntityName())
                .entityType(request.getEntityType())
                .complaintCategory(request.getComplaintCategory())
                .complaintSubject(request.getComplaintSubject())
                .complaintDescription(request.getComplaintDescription())
                .summary(request.getSummary())
                .referenceNumber(request.getReferenceNumber())
                .incidentDate(request.getIncidentDate())
                .complaintStatus(complaintStatus.name())
                .agentStatus(agentStatus.name())
                .createdAt(LocalDateTime.now())
                .build();
        ComplaintEntity saved = complaintRepository.save(complaint);
        log.info("Complaint created. complaintNumber={}, complaintId={}", saved.getComplaintNumber(), saved.getComplaintId());
        return saved;
    }

    private String generateComplaintNumber() {
        log.debug("Generating complaint number");
        long sequence = complaintRepository.nextComplaintSequence();
        int year = LocalDate.now().getYear();
        return "CMP-" + year + "-" + String.format("%06d", sequence);
    }
}