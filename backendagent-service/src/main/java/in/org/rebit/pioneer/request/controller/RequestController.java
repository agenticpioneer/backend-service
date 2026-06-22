package in.org.rebit.pioneer.request.controller;



import in.org.rebit.pioneer.common.util.PageResponse;
import in.org.rebit.pioneer.request.dto.CreateRequestDto;
import in.org.rebit.pioneer.request.dto.RequestSummaryDto;
import in.org.rebit.pioneer.request.entity.RequestEntity;
import in.org.rebit.pioneer.request.service.RequestQueryService;
import in.org.rebit.pioneer.request.service.RequestService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/api/requests")
@RequiredArgsConstructor
public class RequestController {

    private final RequestService requestService;
    private final RequestQueryService requestQueryService;

    @PostMapping("/manual")
    public RequestEntity createManualRequest(@Valid @RequestBody CreateRequestDto dto) {
        log.info("Manual request API called. sender={}", dto.senderEmail());
        return requestService.createManualRequest(dto);
    }

    /**
     * Returns a paginated list of requests, with optional source/status/decision
     * filters and free-text search across sender, customer and entity details.
     */
    @GetMapping
    public PageResponse<RequestSummaryDto> getRequests(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "createdAt") String sortBy,
            @RequestParam(defaultValue = "desc") String sortDir,
            @RequestParam(required = false) String sourceType,
            @RequestParam(required = false) String requestStatus,
            @RequestParam(required = false) String decision,
            @RequestParam(required = false) String search) {
        log.info("Get requests API called. page={}, size={}, sourceType={}, requestStatus={}, decision={}, search={}",
                page, size, sourceType, requestStatus, decision, search);
        return requestQueryService.getRequests(page, size, sortBy, sortDir, sourceType, requestStatus, decision, search);
    }
}