package in.org.rebit.pioneer.complaint.controller;

import in.org.rebit.pioneer.common.util.PageResponse;
import in.org.rebit.pioneer.complaint.dto.ComplaintSummaryDto;
import in.org.rebit.pioneer.complaint.service.ComplaintQueryService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequestMapping("/api/complaints")
@RequiredArgsConstructor
public class ComplaintQueryController {

    private final ComplaintQueryService complaintQueryService;

    /**
     * Returns a paginated list of complaints, with optional status/category filters
     * and free-text search across complaint number, customer and entity details.
     */
    @GetMapping
    public PageResponse<ComplaintSummaryDto> getComplaints(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "createdAt") String sortBy,
            @RequestParam(defaultValue = "desc") String sortDir,
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String search) {
        log.info("Get complaints API called. page={}, size={}, status={}, category={}, search={}", page, size, status, category, search);
        return complaintQueryService.getComplaints(page, size, sortBy, sortDir, status, category, search);
    }
}