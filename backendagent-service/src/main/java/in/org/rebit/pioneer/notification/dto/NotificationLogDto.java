package in.org.rebit.pioneer.notification.dto;

import java.time.LocalDateTime;
import java.util.UUID;

public record NotificationLogDto(
        UUID notificationId,
        UUID requestId,
        String toEmail,
        String subject,
        String body,
        String status,
        String errorMessage,
        LocalDateTime sentAt,
        LocalDateTime createdAt
) {}
