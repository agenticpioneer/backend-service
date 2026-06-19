package in.org.rebit.pioneer.email.scheduler;

import in.org.rebit.pioneer.email.model.IncomingEmail;
import in.org.rebit.pioneer.email.service.EmailReaderService;
import in.org.rebit.pioneer.request.service.RequestService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.util.List;

@Slf4j
@Component
@RequiredArgsConstructor
public class EmailPollingScheduler {

    private final EmailReaderService emailReaderService;
    private final RequestService requestService;

    @Value("${app.mail.enabled:true}")
    private boolean mailEnabled;

    @Scheduled(fixedDelayString = "${app.mail.polling-delay-ms}")
    public void pollEmails() {
        log.info("Email polling scheduler started. enabled={}", mailEnabled);
        if (!mailEnabled) {
            log.info("Email polling skipped because app.mail.enabled=false");
            return;
        }
        List<IncomingEmail> emails = emailReaderService.readUnreadEmails();
        for (IncomingEmail email : emails) {
            requestService.createFromEmail(email);
        }
        log.info("Email polling scheduler completed. emailsProcessed={}", emails.size());
    }
}
