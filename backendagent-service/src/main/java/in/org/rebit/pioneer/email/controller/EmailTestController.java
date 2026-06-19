package in.org.rebit.pioneer.email.controller;

import in.org.rebit.pioneer.email.dto.TestMailRequest;
import in.org.rebit.pioneer.email.model.IncomingEmail;
import in.org.rebit.pioneer.email.service.EmailReaderService;
import in.org.rebit.pioneer.notification.service.NotificationService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/api/email")
@RequiredArgsConstructor
public class EmailTestController {

    private final NotificationService notificationService;
    private final EmailReaderService emailReaderService;

    @PostMapping("/send-test")
    public String sendTestMail(@Valid @RequestBody TestMailRequest request) {
        log.info("Received send test mail request. to={}", request.to());
        notificationService.sendMail(request.to(), request.subject(), request.body());
        return "Mail sent successfully";
    }

    @GetMapping("/read-unread")
    public List<IncomingEmail> readUnreadEmails() {
        log.info("Received manual read unread emails request");
        return emailReaderService.readUnreadEmails();
    }
}
