package in.org.rebit.pioneer.ai.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import in.org.rebit.pioneer.ai.dto.ComplaintIntakeResponse;
import in.org.rebit.pioneer.common.enums.AgentStatus;
import in.org.rebit.pioneer.common.enums.RequestStatus;
import in.org.rebit.pioneer.common.util.TextUtil;
import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;
import in.org.rebit.pioneer.complaint.service.ComplaintService;
import in.org.rebit.pioneer.notification.service.NotificationService;
import in.org.rebit.pioneer.request.entity.RequestEntity;
import in.org.rebit.pioneer.request.service.RequestService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class RequestAgentProcessor {

    private final RequestService requestService;
    private final ComplaintAiService complaintAiService;
    private final ComplaintService complaintService;
    private final NotificationService notificationService;
    private final AgentDecisionLogService agentDecisionLogService;
    private final ObjectMapper objectMapper;
    private final TextUtil textUtil;

    @Scheduled(fixedDelayString = "${app.agent.processing-delay-ms}")
    public void processPendingRequests() {
        log.info("Agent scheduler started");
        List<RequestEntity> requests = requestService.findPendingRequests();
        log.info("Pending requests found: {}", requests.size());
        for (RequestEntity request : requests) {
            processSingleRequest(request);
        }
        log.info("Agent scheduler completed");
    }

    @Transactional
    public void processSingleRequest(RequestEntity request) {
        log.info("Processing request. requestId={}", request.getRequestId());
        try {
            request.setRequestStatus(RequestStatus.AGENT_REVIEW_IN_PROGRESS.name());
            request.setAgentStatus(AgentStatus.PROCESSING.name());
            requestService.save(request);

            ComplaintIntakeResponse aiResponse = complaintAiService.analyze(request);
            applyAiResponse(request, aiResponse);
            agentDecisionLogService.saveDecisionLog(request);
            String decision = decideFinalStatus(request, aiResponse);

            if ("VALID_COMPLAINT".equals(decision)) {
                ComplaintEntity complaint = complaintService.createComplaint(request);

                notificationService.sendComplaintRegisteredMail(
                        request.getCustomerEmail(),
                        request.getCustomerName(),
                        complaint.getComplaintNumber()
                );
            }
            else if ("INSUFFICIENT_INFORMATION".equals(decision)) {
                notificationService.sendMissingInformationMail(
                        request.getSenderEmail(),
                        request.getCustomerName(),
                        parseMissingFields(request.getMissingFields())
                );
            }
            else if ("REJECTED".equals(decision)) {
                notificationService.sendRejectedMail(
                        request.getSenderEmail(),
                        request.getCustomerName(),
                        request.getRejectionReason()
                );
            }
        } catch (Exception ex) {
            log.error("Request processing failed. requestId={}", request.getRequestId(), ex);
            request.setRequestStatus(RequestStatus.FAILED.name());
            request.setAgentStatus(AgentStatus.FAILED.name());
            requestService.save(request);
        }
    }
    private List<String> parseMissingFields(String missingFields) {

        if (missingFields == null || missingFields.isBlank()) {
            return Collections.emptyList();
        }

        return Arrays.stream(
                        missingFields
                                .replace("[", "")
                                .replace("]", "")
                                .replace("\"", "")
                                .split(","))
                .map(String::trim)
                .filter(s -> !s.isBlank())
                .toList();
    }

    private void applyAiResponse(RequestEntity request, ComplaintIntakeResponse response) throws Exception {
        log.info("Applying AI response to request. requestId={}", request.getRequestId());
        if (response.customerInfo() != null) {
            request.setCustomerName(response.customerInfo().customerName());
            request.setCustomerMobile(response.customerInfo().customerMobile());
            request.setCustomerEmail(response.customerInfo().customerEmail());
        }
        if (response.entityInfo() != null) {
            request.setEntityName(response.entityInfo().entityName());
            request.setEntityType(response.entityInfo().entityType());
        }
        if (response.complaintInfo() != null) {
            request.setComplaintCategory(response.complaintInfo().complaintCategory());
            request.setComplaintSubject(response.complaintInfo().complaintSubject());
            request.setComplaintDescription(response.complaintInfo().complaintDescription());
            request.setReferenceNumber(response.complaintInfo().referenceNumber());
            request.setIncidentDate(response.complaintInfo().incidentDate());
        }
        if (response.classificationInfo() != null) {
            request.setRequestDecision(response.classificationInfo().requestDecision());
            request.setConfidenceScore(response.classificationInfo().confidenceScore() == null ? BigDecimal.ZERO : response.classificationInfo().confidenceScore());
            request.setMissingFields(objectMapper.writeValueAsString(response.classificationInfo().missingFields()));
            request.setRejectionReason(response.classificationInfo().rejectionReason());
        }
        request.setUpdatedAt(LocalDateTime.now());
    }

    private String decideFinalStatus(RequestEntity request, ComplaintIntakeResponse response) throws Exception {
        log.info("Deciding final request status. requestId={}", request.getRequestId());
        if (response.classificationInfo() != null && RequestStatus.REJECTED.name().equals(response.classificationInfo().requestDecision())) {
            return RequestStatus.REJECTED.name();
        }
        List<String> missingFields = calculateMissingFields(request);
        if (missingFields.isEmpty()) {
            request.setMissingFields("[]");
            return RequestStatus.VALID_COMPLAINT.name();
        }
        request.setMissingFields(objectMapper.writeValueAsString(missingFields));
        return RequestStatus.INSUFFICIENT_INFORMATION.name();
    }

    private List<String> calculateMissingFields(RequestEntity request) {
        log.info("Calculating missing fields. requestId={}", request.getRequestId());
        List<String> missing = new ArrayList<>();
        if (!textUtil.hasText(request.getCustomerName())) missing.add("customerName");
        if (!textUtil.hasText(request.getCustomerMobile())) missing.add("customerMobile");
        if (!textUtil.hasText(request.getCustomerEmail())) missing.add("customerEmail");
        if (!textUtil.hasText(request.getEntityName())) missing.add("entityName");
        if (!textUtil.hasText(request.getComplaintCategory())) missing.add("complaintCategory");
        if (!textUtil.hasText(request.getComplaintDescription())) missing.add("complaintDescription");
        log.info("Missing fields calculated. requestId={}, missing={}", request.getRequestId(), missing);
        return missing;
    }

    private void handleValidComplaint(RequestEntity request) {
        log.info("Handling valid complaint. requestId={}", request.getRequestId());
        ComplaintEntity complaint = complaintService.createComplaint(request);
        request.setRequestStatus(RequestStatus.COMPLAINT_CREATED.name());
        request.setAgentStatus(AgentStatus.COMPLETED.name());
        requestService.save(request);
        notificationService.sendMail(
                request.getRequestId(),
                resolveCustomerEmail(request),
                "Complaint Registered - " + complaint.getComplaintNumber(),
                "Your complaint has been registered successfully.\nComplaint ID: " + complaint.getComplaintNumber()
        );
    }

    private void handleInsufficientInformation(RequestEntity request) {
        log.info("Handling insufficient information. requestId={}", request.getRequestId());
        request.setRequestStatus(RequestStatus.INSUFFICIENT_INFORMATION.name());
        request.setAgentStatus(AgentStatus.WAITING_FOR_CUSTOMER_INPUT.name());
        requestService.save(request);
        notificationService.sendMail(
                request.getRequestId(),
                resolveCustomerEmail(request),
                "Additional Information Required",
                "We need more information to register your complaint. Missing fields: " + request.getMissingFields()
        );
    }

    private void handleRejectedRequest(RequestEntity request) {
        log.info("Handling rejected request. requestId={}", request.getRequestId());
        request.setRequestStatus(RequestStatus.REJECTED.name());
        request.setAgentStatus(AgentStatus.COMPLETED.name());
        requestService.save(request);
        notificationService.sendMail(
                request.getRequestId(),
                resolveCustomerEmail(request),
                "Request Rejected",
                "Your email could not be registered as a complaint. Reason: " + request.getRejectionReason()
        );
    }

    private String resolveCustomerEmail(RequestEntity request) {
        log.debug("Resolving customer email for requestId={}", request.getRequestId());
        return textUtil.hasText(request.getCustomerEmail()) ? request.getCustomerEmail() : request.getSenderEmail();
    }
}
