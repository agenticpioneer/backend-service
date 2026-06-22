package in.org.rebit.pioneer.request.service;

import in.org.rebit.pioneer.common.enums.AgentStatus;
import in.org.rebit.pioneer.common.enums.RequestStatus;
import in.org.rebit.pioneer.common.enums.SourceType;
import in.org.rebit.pioneer.email.model.IncomingEmail;

import in.org.rebit.pioneer.portal.dto.PortalComplaintCreateRequest;
import in.org.rebit.pioneer.request.dto.CreateRequestDto;
import in.org.rebit.pioneer.request.entity.RequestEntity;
import in.org.rebit.pioneer.request.repository.RequestRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
public class RequestService {

    private final RequestRepository requestRepository;

    @Transactional
    public RequestEntity createFromEmail(IncomingEmail email) {
        log.info("Creating request from email. messageId={}, sender={}", email.messageId(), email.senderEmail());
        return saveNewEmailRequest(email);
    }

    @Transactional
    public RequestEntity createManualRequest(CreateRequestDto dto) {
        log.info("Creating manual test request. sender={}", dto.senderEmail());
        IncomingEmail email = new IncomingEmail(
                "manual-" + UUID.randomUUID(),
                dto.senderEmail(),
                null,
                dto.subject(),
                dto.body(),
                LocalDateTime.now()
        );
        return saveNewEmailRequest(email);
    }

    /**
     * Creates a request directly from a portal complaint submission. No AI review is
     * performed: the request is marked as a fully decided, valid complaint right away.
     */
    @Transactional
    public RequestEntity createPortalRequest(PortalComplaintCreateRequest dto) {
        log.info("Creating portal request. customerMobile={}, entityName={}", dto.customerMobile(), dto.entityName());
        LocalDateTime now = LocalDateTime.now();
        RequestEntity request = RequestEntity.builder()
                .requestId(UUID.randomUUID())
                .sourceType(SourceType.PORTAL.name())
                .customerName(dto.customerName())
                .customerMobile(dto.customerMobile())
                .customerEmail(dto.customerEmail())
                .entityName(dto.entityName())
                .entityType(dto.entityType())
                .complaintCategory(dto.complaintCategory())
                .complaintSubject(dto.complaintSubject())
                .complaintDescription(dto.complaintDescription())
                .referenceNumber(dto.referenceNumber())
                .incidentDate(dto.incidentDate())
                .requestDecision(RequestStatus.VALID_COMPLAINT.name())
                .confidenceScore(new BigDecimal("1.00"))
                .requestStatus(RequestStatus.COMPLETED.name())
                .agentStatus(AgentStatus.PORTAL_SUBMITTED.name())
                .receivedAt(now)
                .createdAt(now)
                .updatedAt(now)
                .build();
        RequestEntity saved = requestRepository.save(request);
        log.info("Portal request created. requestId={}", saved.getRequestId());
        return saved;
    }

    public List<RequestEntity> findPendingRequests() {
        log.info("Fetching pending requests for agent processing");
        return requestRepository.findTop10ByRequestStatusOrderByCreatedAtAsc(RequestStatus.RECEIVED.name());
    }

    @Transactional
    public RequestEntity save(RequestEntity request) {
        log.info("Saving request. requestId={}, status={}", request.getRequestId(), request.getRequestStatus());
        request.setUpdatedAt(LocalDateTime.now());
        return requestRepository.save(request);
    }

    private RequestEntity saveNewEmailRequest(IncomingEmail email) {
        log.info("Saving new email request. messageId={}", email.messageId());
        LocalDateTime now = LocalDateTime.now();
        RequestEntity request = RequestEntity.builder()
                .requestId(UUID.randomUUID())
                .sourceType(SourceType.EMAIL.name())
                .senderEmail(email.senderEmail())
                .rawSubject(email.subject())
                .rawBody(email.body())
                .requestStatus(RequestStatus.RECEIVED.name())
                .agentStatus(AgentStatus.PENDING.name())
                .receivedAt(email.receivedAt())
                .createdAt(now)
                .updatedAt(now)
                .build();
        RequestEntity saved = requestRepository.save(request);
        log.info("New request created. requestId={}", saved.getRequestId());
        return saved;
    }
}
