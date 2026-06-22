package in.org.rebit.pioneer.complaint.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import in.org.rebit.pioneer.ai.dto.ResolutionRecommendation;
import in.org.rebit.pioneer.ai.service.ResolutionAgentService;
import in.org.rebit.pioneer.common.enums.AgentStatus;
import in.org.rebit.pioneer.common.enums.ComplaintStatus;
import in.org.rebit.pioneer.common.util.TextUtil;
import in.org.rebit.pioneer.complaint.entity.ComplaintAgentAnalysisEntity;
import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;
import in.org.rebit.pioneer.complaint.entity.ComplaintResolutionEntity;
import in.org.rebit.pioneer.complaint.repository.ComplaintAgentAnalysisRepository;
import in.org.rebit.pioneer.complaint.repository.ComplaintRepository;
import in.org.rebit.pioneer.complaint.repository.ComplaintResolutionRepository;
import in.org.rebit.pioneer.policy.entity.PolicyMasterEntity;
import in.org.rebit.pioneer.policy.service.PolicyRetrievalService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Collections;
import java.util.List;
import java.util.UUID;

/**
 * Final stage of the complaint pipeline: takes the investigation summary produced for a
 * complaint, retrieves the most relevant policy_master entries via full-text search
 * (see PolicyRetrievalService), and asks the LLM to draft a policy-grounded resolution.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class ResolutionProcessingService {

    @Value("${spring.ai.openai.chat.options.model}")
    private String modelName;

    private final ComplaintRepository complaintRepository;
    private final ComplaintAgentAnalysisRepository analysisRepository;
    private final ComplaintResolutionRepository resolutionRepository;
    private final PolicyRetrievalService policyRetrievalService;
    private final ResolutionAgentService resolutionAgentService;
    private final ObjectMapper objectMapper;
    private final TextUtil textUtil;

    public void processPendingComplaints() {
        log.info("Started processing complaints ready for resolution");

        var complaints = complaintRepository
                .findTop10ByComplaintStatusAndAgentStatusOrderByCreatedAtAsc(
                        ComplaintStatus.UNDER_REVIEW.name(),
                        "AGENT_RECOMMENDED"
                );

        log.info("Found {} complaints ready for resolution", complaints.size());

        for (ComplaintEntity complaint : complaints) {
            processSingleComplaint(complaint);
        }

        log.info("Completed processing complaints ready for resolution");
    }

    public void processSingleComplaint(ComplaintEntity complaint) {
        log.info("Started resolution processing for complaintNumber={}", complaint.getComplaintNumber());

        try {
            complaint.setAgentStatus(AgentStatus.RESOLUTION_IN_PROGRESS.name());
            complaintRepository.save(complaint);

            ComplaintAgentAnalysisEntity analysis = analysisRepository
                    .findByComplaintIdOrderByCreatedAtDesc(complaint.getComplaintId())
                    .stream()
                    .findFirst()
                    .orElse(null);

            String searchText = buildSearchText(complaint, analysis);
            List<PolicyMasterEntity> matchedPolicies =
                    policyRetrievalService.findRelevantPolicies(complaint.getComplaintCategory(), searchText);

            log.info("Matched {} policies for complaintNumber={}", matchedPolicies.size(), complaint.getComplaintNumber());

            ResolutionRecommendation recommendation =
                    resolutionAgentService.resolve(complaint, analysis, matchedPolicies);

            saveResolution(complaint, analysis, recommendation);

            boolean escalated = "ESCALATED".equalsIgnoreCase(recommendation.finalStatus());
            complaint.setComplaintStatus(escalated
                    ? ComplaintStatus.UNDER_REVIEW.name()
                    : ComplaintStatus.RESOLVED.name());
            complaint.setAgentStatus(escalated
                    ? AgentStatus.RESOLUTION_FAILED.name()
                    : AgentStatus.RESOLUTION_SUCCESS.name());
            complaintRepository.save(complaint);

            log.info("Resolution processing completed for complaintNumber={}, finalStatus={}",
                    complaint.getComplaintNumber(), recommendation.finalStatus());

        } catch (Exception e) {
            log.error("Resolution processing failed for complaintNumber={}", complaint.getComplaintNumber(), e);
            complaint.setAgentStatus(AgentStatus.RESOLUTION_FAILED.name());
            complaintRepository.save(complaint);
        }
    }

    private void saveResolution(
            ComplaintEntity complaint,
            ComplaintAgentAnalysisEntity analysis,
            ResolutionRecommendation recommendation
    ) throws Exception {
        List<String> matchedPolicyCodes = recommendation.matchedPolicyCodes() == null
                ? Collections.emptyList()
                : recommendation.matchedPolicyCodes();

        ComplaintResolutionEntity resolution = ComplaintResolutionEntity.builder()
                .resolutionId(UUID.randomUUID())
                .complaintId(complaint.getComplaintId())
                .analysisId(analysis != null ? analysis.getAnalysisId() : null)
                .modelName(modelName)
                .matchedPolicyCodes(objectMapper.writeValueAsString(matchedPolicyCodes))
                .resolutionSummary(recommendation.resolutionSummary())
                .resolutionText(recommendation.resolutionText())
                .customerCommunication(recommendation.customerCommunication())
                .compensationApplicable(recommendation.compensationApplicable())
                .compensationNote(recommendation.compensationNote())
                .finalStatus(recommendation.finalStatus())
                .confidenceScore(recommendation.confidenceScore() == null ? BigDecimal.ZERO : recommendation.confidenceScore())
                .rawResponse(objectMapper.writeValueAsString(recommendation))
                .createdAt(LocalDateTime.now())
                .build();

        resolutionRepository.save(resolution);
    }

    /**
     * The investigation summary is explicitly written to be "suitable for vector search and
     * policy retrieval" (see ComplaintInvestigationAgentService), so it is preferred here as
     * the full-text search query against policy_master.
     */
    private String buildSearchText(ComplaintEntity complaint, ComplaintAgentAnalysisEntity analysis) {
        String investigationSummary = analysis != null ? analysis.getInvestigationSummary() : null;
        String base = textUtil.hasText(investigationSummary) ? investigationSummary : complaint.getSummary();
        String description = complaint.getComplaintDescription();

        StringBuilder builder = new StringBuilder();
        if (textUtil.hasText(base)) {
            builder.append(base).append(" ");
        }
        if (textUtil.hasText(description)) {
            builder.append(description);
        }
        return builder.toString().trim();
    }
}
