package in.org.rebit.pioneer.notification.repository;

import in.org.rebit.pioneer.notification.entity.NotificationLogEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.UUID;

public interface NotificationLogRepository extends JpaRepository<NotificationLogEntity, UUID> {
}
