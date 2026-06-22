package in.org.rebit.pioneer.ai.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import in.org.rebit.pioneer.ai.dto.ResolutionRecommendation;
import in.org.rebit.pioneer.complaint.entity.ComplaintAgentAnalysisEntity;
import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;
import in.org.rebit.pioneer.common.util.TextUtil;
import in.org.rebit.pioneer.policy.entity.PolicyMasterEntity;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class ResolutionAgentService {

    private final ChatClient chatClient;
    private final ObjectMapper objectMapper;
    private final TextUtil textUtil;

    public ResolutionRecommendation resolve(
            ComplaintEntity complaint,
            ComplaintAgentAnalysisEntity analysis,
            List<PolicyMasterEntity> matchedPolicies
    ) {
        log.info("Starting resolution AI analysis. complaintNumber={}", complaint.getComplaintNumber());

        String prompt = buildPrompt(complaint, analysis, matchedPolicies);

        try {
            String rawResponse = chatClient.prompt()
                    .user(prompt)
                    .call()
                    .content();

            log.info("Resolution AI raw response received. complaintNumber={}", complaint.getComplaintNumber());
            log.debug("Resolution AI raw response for complaintNumber={}: {}", complaint.getComplaintNumber(), rawResponse);

            String cleanJson = textUtil.cleanJson(rawResponse);
            return objectMapper.readValue(cleanJson, ResolutionRecommendation.class);
        } catch (Exception ex) {
            log.error("Resolution AI analysis failed. complaintNumber={}", complaint.getComplaintNumber(), ex);
            return fallbackResponse();
        }
    }

    private String buildPrompt(
            ComplaintEntity complaint,
            ComplaintAgentAnalysisEntity analysis,
            List<PolicyMasterEntity> matchedPolicies
    ) {
        String policyContext = matchedPolicies.isEmpty()
                ? "No matching policy was found in policy_master for this complaint. Rely on general RBI customer-protection principles and recommend manual policy lookup."
                : matchedPolicies.stream()
                        .map(this::formatPolicy)
                        .collect(Collectors.joining("\n\n"));

        return """
                You are an AI Resolution Agent assisting the Ombudsman Officer in the Reserve Bank of
                India Complaint Management System. You do NOT resolve complaints yourself — you draft a
                recommendation that the Ombudsman Officer will review, and may accept, modify, or reject.

                You are given a complaint, an officer's investigation summary, and the most relevant
                bank/RBI policy excerpts retrieved from the policy knowledge base. Use ONLY this
                information to draft a recommendation. Do not invent policy provisions not present below.

                IMPORTANT RULES:
                1. Base your recommendation strictly on the supplied policy excerpts and complaint facts.
                2. If the policies do not clearly cover the complaint, set finalStatus to "ESCALATED"
                   and explain why in resolutionText, rather than guessing.
                3. compensationApplicable should be true only if a supplied policy excerpt supports
                   compensation/refund/reversal for this fact pattern.
                4. customerCommunication must be a short, polite, ready-to-send message to the customer
                   explaining the recommended outcome in plain language (no internal jargon), making
                   clear that this is a recommendation pending the Ombudsman Officer's final decision.
                5. matchedPolicyCodes must list only the policy_code values you actually relied on.
                6. finalStatus must be one of: RECOMMENDED, ESCALATED. Use "RECOMMENDED" when you are
                   recommending a resolution for the Ombudsman Officer's approval — never use "RESOLVED",
                   since only the Ombudsman Officer can mark a complaint as resolved.
                7. Return ONLY valid JSON. No markdown. No explanation outside the JSON.

                COMPLAINT:
                Complaint Number: %s
                Customer Name: %s
                Category: %s
                Entity Name: %s
                Subject: %s
                Description: %s
                Reference Number: %s
                Incident Date: %s

                INVESTIGATION SUMMARY (from officer/investigation agent):
                %s
                Recommended Action: %s

                RETRIEVED POLICY EXCERPTS:
                %s

                Return JSON exactly in this format:
                {
                  "resolutionSummary": "",
                  "resolutionText": "",
                  "customerCommunication": "",
                  "compensationApplicable": false,
                  "compensationNote": "",
                  "finalStatus": "RECOMMENDED",
                  "confidenceScore": 0.0,
                  "matchedPolicyCodes": []
                }
                """.formatted(
                complaint.getComplaintNumber(),
                complaint.getCustomerName(),
                complaint.getComplaintCategory(),
                complaint.getEntityName(),
                complaint.getComplaintSubject(),
                complaint.getComplaintDescription(),
                complaint.getReferenceNumber(),
                complaint.getIncidentDate(),
                analysis != null ? analysis.getInvestigationSummary() : complaint.getSummary(),
                analysis != null ? analysis.getRecommendedAction() : "Not available",
                policyContext
        );
    }

    private String formatPolicy(PolicyMasterEntity policy) {
        return ("Policy Code: %s\nTitle: %s\nSource: %s\nSummary: %s\nPolicy Text: %s").formatted(
                policy.getPolicyCode(),
                policy.getPolicyTitle(),
                policy.getSourceName(),
                policy.getSummary(),
                policy.getPolicyText()
        );
    }

    private ResolutionRecommendation fallbackResponse() {
        return new ResolutionRecommendation(
                "AI resolution analysis failed. Manual review required.",
                "The AI agent could not generate a resolution for this complaint. An officer must review the complaint and matched policies manually.",
                "We are still reviewing your complaint and will get back to you shortly.",
                false,
                null,
                "ESCALATED",
                BigDecimal.valueOf(0.0),
                Collections.emptyList()
        );
    }
}
