package in.org.rebit.pioneer.notification.service;

import in.org.rebit.pioneer.notification.entity.NotificationLogEntity;
import in.org.rebit.pioneer.notification.repository.NotificationLogRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.UUID;

import java.util.List;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class NotificationService {

    @Value("${app.complaint.tracking-base-url}")
    private String trackingBaseUrl;

    private final JavaMailSender mailSender;
    private final NotificationLogRepository notificationLogRepository;

    public void sendMail(String to, String subject, String body) {
        log.info("Sending email without requestId. to={}, subject={}", to, subject);
        sendMail(null, to, subject, body);
    }

    @Transactional
    public void sendMail(UUID requestId, String to, String subject, String body) {
        log.info("Sending email. requestId={}, to={}, subject={}", requestId, to, subject);
        LocalDateTime now = LocalDateTime.now();
        NotificationLogEntity logEntity = NotificationLogEntity.builder()
                .notificationId(UUID.randomUUID())
                .requestId(requestId)
                .toEmail(to)
                .subject(subject)
                .body(body)
                .status("PENDING")
                .createdAt(now)
                .build();

        if (to == null || to.isBlank()) {
            log.warn("Email not sent because recipient is empty. requestId={}", requestId);
            logEntity.setStatus("FAILED");
            logEntity.setErrorMessage("Recipient email is empty");
            notificationLogRepository.save(logEntity);
            return;
        }

        try {
            SimpleMailMessage message = new SimpleMailMessage();
            message.setTo(to);
            message.setSubject(subject);
            message.setText(body);
            mailSender.send(message);
            logEntity.setStatus("SENT");
            logEntity.setSentAt(LocalDateTime.now());
            notificationLogRepository.save(logEntity);
            log.info("Email sent successfully. requestId={}, to={}", requestId, to);
        } catch (Exception ex) {
            log.error("Email sending failed. requestId={}, to={}", requestId, to, ex);
            logEntity.setStatus("FAILED");
            logEntity.setErrorMessage(ex.getMessage());
            notificationLogRepository.save(logEntity);
        }
    }

    public void sendComplaintRegisteredMail(String toEmail, String customerName, String complaintNumber) {
        String trackingUrl = trackingBaseUrl + "?complaintId=" + complaintNumber;

        String subject = "Reserve Bank of India - Complaint Registered Successfully";

        String body = """
            Dear %s,

            Thank you for raising your complaint with the Reserve Bank of India Complaint Management System.

            Your complaint has been registered successfully.

            Complaint ID: %s

            You can track the status of your complaint using the below link:
            %s

            Please keep the Complaint ID for future reference.

            Regards,
            Reserve Bank of India
            Complaint Management System
            """.formatted(defaultName(customerName), complaintNumber, trackingUrl);

        sendMail(toEmail, subject, body);
    }
    public void sendMissingInformationMail(String toEmail, String customerName, List<String> missingFields) {
        String subject = "Reserve Bank of India - Additional Information Required";

        String readableMissingFields = missingFields.stream()
                .map(this::toReadableFieldName)
                .map(field -> "- " + field)
                .collect(Collectors.joining("\n"));

        String body = """
            Dear %s,

            Thank you for contacting the Reserve Bank of India Complaint Management System.

            We reviewed your email. It appears to be related to a complaint, but we are unable to register it because some required information is missing.

            Please reply to this email with the below details:

            %s

            Once we receive the above information, we will proceed with registering your complaint.
            
            Otherwise please visit our CMS portal for easy way of reporting complaint.

            Regards,
            Reserve Bank of India
            Complaint Management System
            """.formatted(defaultName(customerName), readableMissingFields);

        sendMail(toEmail, subject, body);
    }

    public void sendRejectedMail(String toEmail, String customerName, String rejectionReason) {
        String subject = "Reserve Bank of India - Request Could Not Be Registered";

        String body = """
            Dear %s,

            Thank you for contacting the Reserve Bank of India Complaint Management System.

            Based on our review, your email could not be registered as a complaint because it does not appear to be related to a valid complaint request.

            Reason:
            %s

            If you intended to raise a complaint, please send a new email with the following details:
            - Customer name
            - Mobile number
            - Email address
            - Bank or entity name
            - Complaint category
            - Complaint description
            
            Otherwise please visit our CMS portal for easy way of reporting complaint.


            Regards,
            Reserve Bank of India
            Complaint Management System
            """.formatted(defaultName(customerName), defaultReason(rejectionReason));

        sendMail(toEmail, subject, body);
    }
    private String defaultName(String customerName) {
        return customerName == null || customerName.isBlank() ? "Customer" : customerName;
    }

    private String defaultReason(String reason) {
        return reason == null || reason.isBlank()
                ? "The email is not related to the complaint management system."
                : reason;
    }

    private String toReadableFieldName(String field) {
        return switch (field) {
            case "customerName" -> "Customer name";
            case "customerMobile" -> "Mobile number";
            case "customerEmail" -> "Email address";
            case "entityName" -> "Bank or entity name";
            case "complaintCategory" -> "Complaint category such as UPI, Loan, Credit Card, Debit Card, or Savings Account";
            case "complaintDescription" -> "Brief description of the complaint";
            default -> field;
        };
    }
}
