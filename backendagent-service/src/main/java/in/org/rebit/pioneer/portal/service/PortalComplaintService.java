package in.org.rebit.pioneer.portal.service;

import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;
import in.org.rebit.pioneer.complaint.service.ComplaintService;
import in.org.rebit.pioneer.notification.service.NotificationService;
import in.org.rebit.pioneer.portal.dto.PortalComplaintCreateRequest;
import in.org.rebit.pioneer.portal.dto.PortalComplaintCreateResponse;
import in.org.rebit.pioneer.request.entity.RequestEntity;
import in.org.rebit.pioneer.request.service.RequestService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Slf4j
@Service
@RequiredArgsConstructor
public class PortalComplaintService {

    private final RequestService requestService;
    private final ComplaintService complaintService;
    private final NotificationService notificationService;

    /**
     * Registers a complaint submitted directly through the portal. Skips the AI agent
     * entirely: a request and complaint are created in one shot, already in their
     * final "valid complaint" state, then a registration email is sent.
     */
    @Transactional
    public PortalComplaintCreateResponse createComplaint(PortalComplaintCreateRequest dto) {
        log.info("Creating portal complaint. customerMobile={}, entityName={}", dto.customerMobile(), dto.entityName());

        RequestEntity request = requestService.createPortalRequest(dto);
        ComplaintEntity complaint = complaintService.createPortalComplaint(request);

        notificationService.sendComplaintRegisteredMail(
                complaint.getCustomerEmail(), complaint.getCustomerName(), complaint.getComplaintNumber());

        PortalComplaintCreateResponse response = new PortalComplaintCreateResponse(
                complaint.getComplaintId(),
                complaint.getComplaintNumber(),
                request.getRequestId(),
                complaint.getComplaintStatus(),
                "Complaint registered successfully"
        );
        log.info("Portal complaint created. complaintNumber={}, complaintId={}", complaint.getComplaintNumber(), complaint.getComplaintId());
        return response;
    }
}