package in.org.rebit.pioneer.complaint.scheduler;

import in.org.rebit.pioneer.complaint.service.ResolutionProcessingService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
@Slf4j
public class ResolutionProcessingScheduler {

    private final ResolutionProcessingService resolutionProcessingService;

    @Scheduled(fixedDelayString = "${app.resolution.processing-delay-ms:60000}")
    public void processResolutions() {
        log.info("Resolution processing scheduler triggered");
        resolutionProcessingService.processPendingComplaints();
        log.info("Resolution processing scheduler completed");
    }
}
