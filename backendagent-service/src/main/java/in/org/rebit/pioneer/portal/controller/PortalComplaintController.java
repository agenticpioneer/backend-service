package in.org.rebit.pioneer.portal.controller;

import in.org.rebit.pioneer.portal.dto.PortalComplaintCreateRequest;
import in.org.rebit.pioneer.portal.dto.PortalComplaintCreateResponse;
import in.org.rebit.pioneer.portal.service.PortalComplaintService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/api/portal/complaints")
@RequiredArgsConstructor
public class PortalComplaintController {

    private final PortalComplaintService portalComplaintService;

    /**
     * Registers a complaint submitted directly from the portal, without an email
     * and without going through the AI agent review.
     */
    @PostMapping
    public ResponseEntity<PortalComplaintCreateResponse> createComplaint(@Valid @RequestBody PortalComplaintCreateRequest request) {
        log.info("Portal complaint creation API called. customerMobile={}", request.customerMobile());
        PortalComplaintCreateResponse response = portalComplaintService.createComplaint(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }
}