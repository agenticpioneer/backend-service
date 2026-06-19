package in.org.rebit.pioneer.request.service;

import in.org.rebit.pioneer.common.dto.PageResponse;
import in.org.rebit.pioneer.request.dto.RequestMapper;
import in.org.rebit.pioneer.request.dto.RequestSummaryDto;
import in.org.rebit.pioneer.request.entity.RequestEntity;
import in.org.rebit.pioneer.request.repository.RequestRepository;
import in.org.rebit.pioneer.request.specification.RequestSpecifications;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;

@Slf4j
@Service
@RequiredArgsConstructor
public class RequestQueryService {

    private final RequestRepository requestRepository;

    /**
     * Returns a server-side paginated, filterable, searchable list of requests.
     */
    public PageResponse<RequestSummaryDto> getRequests(int page, int size, String sortBy, String sortDir,
                                                        String sourceType, String requestStatus, String decision, String search) {
        log.info("Fetching requests. page={}, size={}, sortBy={}, sortDir={}, sourceType={}, requestStatus={}, decision={}, search={}",
                page, size, sortBy, sortDir, sourceType, requestStatus, decision, search);

        Sort sort = "asc".equalsIgnoreCase(sortDir) ? Sort.by(sortBy).ascending() : Sort.by(sortBy).descending();
        Pageable pageable = PageRequest.of(page, size, sort);
        Specification<RequestEntity> spec = RequestSpecifications.withFilters(sourceType, requestStatus, decision, search);

        Page<RequestEntity> result = requestRepository.findAll(spec, pageable);
        PageResponse<RequestSummaryDto> response = PageResponse.of(result, RequestMapper::toSummaryDto);

        log.info("Fetched requests. totalElements={}, totalPages={}", response.totalElements(), response.totalPages());
        return response;
    }
}