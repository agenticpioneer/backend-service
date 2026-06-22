package in.org.rebit.pioneer.complaint.repository;

import in.org.rebit.pioneer.complaint.entity.ComplaintResolutionEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface ComplaintResolutionRepository extends JpaRepository<ComplaintResolutionEntity, UUID> {

    List<ComplaintResolutionEntity> findByComplaintIdOrderByCreatedAtDesc(UUID complaintId);
}
