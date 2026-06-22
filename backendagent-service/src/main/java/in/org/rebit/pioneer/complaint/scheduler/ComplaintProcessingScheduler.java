package in.org.rebit.pioneer.complaint.scheduler;

import in.org.rebit.pioneer.complaint.service.ComplaintProcessingService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
@Slf4j
public class ComplaintProcessingScheduler {

    private final ComplaintProcessingService complaintProcessingService;

    @Scheduled(fixedDelayString = "${app.complaint.processing-delay-ms:60000}")
    public void processComplaints() {
        log.info("Complaint processing scheduler triggered");
        complaintProcessingService.processPendingComplaints();
        log.info("Complaint processing scheduler completed");
    }
}