package in.org.rebit.pioneer.complaint.repository;

import in.org.rebit.pioneer.complaint.entity.ComplaintAgentAnalysisEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface ComplaintAgentAnalysisRepository extends JpaRepository<ComplaintAgentAnalysisEntity, UUID> {

    List<ComplaintAgentAnalysisEntity> findByComplaintIdOrderByCreatedAtDesc(UUID complaintId);
}