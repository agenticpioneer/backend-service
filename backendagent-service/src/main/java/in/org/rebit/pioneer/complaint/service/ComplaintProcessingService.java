package in.org.rebit.pioneer.complaint.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import in.org.rebit.pioneer.ai.dto.ComplaintAgentRecommendation;
import in.org.rebit.pioneer.ai.service.ComplaintInvestigationAgentService;
import in.org.rebit.pioneer.complaint.entity.ComplaintAgentAnalysisEntity;
import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;
import in.org.rebit.pioneer.complaint.repository.ComplaintAgentAnalysisRepository;
import in.org.rebit.pioneer.complaint.repository.ComplaintRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class ComplaintProcessingService {

    @Value("${spring.ai.openai.chat.options.model}")
    private String modelName;


    private final ComplaintRepository complaintRepository;
    private final ComplaintAgentAnalysisRepository analysisRepository;
    private final ComplaintInvestigationAgentService investigationAgentService;
    private final ObjectMapper objectMapper;

    public void processPendingComplaints() {
        log.info("Started processing pending complaints for agent analysis");

        var complaints = complaintRepository
                .findTop10ByComplaintStatusAndAgentStatusOrderByCreatedAtAsc(
                        "REGISTERED",
                        "COMPLETED"
                );

        log.info("Found {} complaints for agent analysis", complaints.size());

        for (ComplaintEntity complaint : complaints) {
            processSingleComplaint(complaint);
        }

        log.info("Completed processing pending complaints for agent analysis");
    }

    public void processSingleComplaint(ComplaintEntity complaint) {
        log.info("Started agent processing for complaintNumber={}",
                complaint.getComplaintNumber());

        try {
            complaint.setAgentStatus("AGENT_ANALYZING");
            complaintRepository.save(complaint);

            ComplaintAgentRecommendation recommendation =
                    investigationAgentService.analyzeComplaint(complaint);

            String rawResponse = objectMapper.writeValueAsString(recommendation);

            ComplaintAgentAnalysisEntity analysis = ComplaintAgentAnalysisEntity.builder()
                    .analysisId(UUID.randomUUID())
                    .complaintId(complaint.getComplaintId())
                    .modelName(modelName)
                    .investigationSummary(recommendation.investigationSummary())
                    .priority(recommendation.priority())
                    .department(recommendation.department())
                    .riskLevel(recommendation.riskLevel())
                    .recommendedAction(recommendation.recommendedAction())
                    .officerNote(recommendation.officerNote())
                    .nextStatus(recommendation.nextStatus())
                    .rawResponse(rawResponse)
                    .createdAt(LocalDateTime.now())
                    .build();

            analysisRepository.save(analysis);

            complaint.setComplaintStatus(recommendation.nextStatus());
            complaint.setAgentStatus("AGENT_RECOMMENDED");
            complaintRepository.save(complaint);

            log.info("Agent processing completed for complaintNumber={}",
                    complaint.getComplaintNumber());

        } catch (Exception e) {
            log.error("Agent processing failed for complaintNumber={}",
                    complaint.getComplaintNumber(), e);

            complaint.setAgentStatus("AGENT_FAILED");
            complaintRepository.save(complaint);
        }
    }
}