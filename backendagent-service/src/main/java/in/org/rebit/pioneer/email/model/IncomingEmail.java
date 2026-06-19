package in.org.rebit.pioneer.email.model;

import java.time.LocalDateTime;

public record IncomingEmail(
        String messageId,
        String senderEmail,
        String senderName,
        String subject,
        String body,
        LocalDateTime receivedAt
) {}
