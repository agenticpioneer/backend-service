package in.org.rebit.pioneer.ai.repository;

import in.org.rebit.pioneer.ai.entity.AgentDecisionLogEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.UUID;

public interface AgentDecisionLogRepository extends JpaRepository<AgentDecisionLogEntity, UUID> {
}
