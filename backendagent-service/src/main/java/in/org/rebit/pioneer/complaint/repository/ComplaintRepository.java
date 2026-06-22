package in.org.rebit.pioneer.complaint.repository;

import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;

import java.time.LocalDateTime;
import java.util.Collection;
import java.util.List;
import java.util.UUID;

public interface ComplaintRepository extends JpaRepository<ComplaintEntity, UUID>, JpaSpecificationExecutor<ComplaintEntity> {

    @Query(value = "SELECT nextval('complaint_number_seq')", nativeQuery = true)
    Long nextComplaintSequence();

    long countByComplaintStatus(String complaintStatus);

    long countByComplaintStatusIn(Collection<String> complaintStatuses);

    long countByCreatedAtBetween(LocalDateTime start, LocalDateTime end);

    List<ComplaintEntity> findTop10ByComplaintStatusAndAgentStatusOrderByCreatedAtAsc(
            String complaintStatus,
            String agentStatus
    );
}