package in.org.rebit.pioneer.complaint.service;

import in.org.rebit.pioneer.common.util.PageResponse;
import in.org.rebit.pioneer.complaint.dto.ComplaintMapper;
import in.org.rebit.pioneer.complaint.dto.ComplaintSummaryDto;
import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;
import in.org.rebit.pioneer.complaint.repository.ComplaintRepository;
import in.org.rebit.pioneer.complaint.specification.ComplaintSpecifications;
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
public class ComplaintQueryService {

    private final ComplaintRepository complaintRepository;

    /**
     * Returns a server-side paginated, filterable, searchable list of complaints
     * for the portal's complaint list screen.
     */
    public PageResponse<ComplaintSummaryDto> getComplaints(int page, int size, String sortBy, String sortDir,
                                                            String status, String category, String search) {
        log.info("Fetching complaints. page={}, size={}, sortBy={}, sortDir={}, status={}, category={}, search={}",
                page, size, sortBy, sortDir, status, category, search);

        Sort sort = "asc".equalsIgnoreCase(sortDir) ? Sort.by(sortBy).ascending() : Sort.by(sortBy).descending();
        Pageable pageable = PageRequest.of(page, size, sort);
        Specification<ComplaintEntity> spec = ComplaintSpecifications.withFilters(status, category, search);

        Page<ComplaintEntity> result = complaintRepository.findAll(spec, pageable);
        PageResponse<ComplaintSummaryDto> response = PageResponse.of(result, ComplaintMapper::toSummaryDto);

        log.info("Fetched complaints. totalElements={}, totalPages={}", response.totalElements(), response.totalPages());
        return response;
    }
}