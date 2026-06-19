package in.org.rebit.pioneer.request.repository;

import in.org.rebit.pioneer.request.entity.RequestEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

public interface RequestRepository extends JpaRepository<RequestEntity, UUID>, JpaSpecificationExecutor<RequestEntity> {

    List<RequestEntity> findTop10ByRequestStatusOrderByCreatedAtAsc(String requestStatus);

    long countBySourceType(String sourceType);

    long countByRequestDecision(String requestDecision);

    long countByCreatedAtBetween(LocalDateTime start, LocalDateTime end);
}