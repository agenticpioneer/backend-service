package in.org.rebit.pioneer.ai.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import in.org.rebit.pioneer.ai.dto.ComplaintAgentRecommendation;
import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
@Slf4j
public class ComplaintInvestigationAgentService {

    private final ChatClient chatClient;
    private final ObjectMapper objectMapper;

    public ComplaintAgentRecommendation analyzeComplaint(ComplaintEntity complaint) {
        log.info("Starting complaint investigation AI analysis. complaintNumber={}",
                complaint.getComplaintNumber());

        String prompt = """
                You are an AI Complaint Investigation Agent for Reserve Bank of India Complaint Management System.
                
                Your responsibility is to analyze the complaint, prepare investigation context, and assist officers in understanding the issue.
                
                IMPORTANT RULES:
                
                1. Analyze the complaint carefully.
                2. Understand the actual customer grievance.
                3. Generate a concise investigation summary suitable for vector embedding and policy retrieval.
                4. Determine priority based on customer impact and urgency.
                5. Determine department responsible for investigation.
                6. Determine risk level.
                7. Suggest the next investigation action for the officer.
                8. Create a short officer note suitable for dashboard display.
                9. Do NOT generate final resolution.
                10. Do NOT decide compensation, refund, or final outcome.
                11. Do NOT generate SLA.
                12. Return ONLY valid JSON.
                13. No markdown.
                14. No explanation.
                
                Department must be one of:
                
                * DIGITAL_PAYMENTS
                * CARD_SERVICES
                * LOAN_SERVICES
                * ACCOUNT_SERVICES
                * GENERAL_BANKING
                
                Priority must be one of:
                
                * LOW
                * MEDIUM
                * HIGH
                
                Risk Level must be one of:
                
                * LOW
                * MEDIUM
                * HIGH
                
                Complaint Details:
                
                Complaint Number: %s
                Customer Name: %s
                Customer Email: %s
                Entity Name: %s
                Category: %s
                Subject: %s
                Description: %s
                Reference Number: %s
                Incident Date: %s
                
                Return JSON exactly:
                
                {
                "investigationSummary": "",
                "priority": "MEDIUM",
                "department": "GENERAL_BANKING",
                "riskLevel": "LOW",
                "recommendedAction": "",
                "officerNote": "",
                "nextStatus": "UNDER_REVIEW"
                }
                
                Field Guidance:
                
                investigationSummary:
                
                * 2 to 4 sentences.
                * Clear business summary.
                * Must be suitable for vector search and policy retrieval.
                
                recommendedAction:
                
                * Specific next investigation step.
                * Example: "Verify UTR details and transaction status with beneficiary bank."
                
                officerNote:
                
                * One-line dashboard summary.
                * Example: "Customer reports failed UPI transaction where amount was debited but not credited."
                
                nextStatus:
                
                * Always return "UNDER_REVIEW".
                
                """.formatted(
                complaint.getComplaintNumber(),
                complaint.getCustomerName(),
                complaint.getCustomerEmail(),
                complaint.getEntityName(),
                complaint.getComplaintCategory(),
                complaint.getComplaintSubject(),
                complaint.getComplaintDescription(),
                complaint.getReferenceNumber(),
                complaint.getIncidentDate()
        );

        try {
            String rawResponse = chatClient.prompt()
                    .user(prompt)
                    .call()
                    .content();

            log.info("AI raw response received for complaintNumber={}", complaint.getComplaintNumber());

            String cleanJson = rawResponse
                    .replace("```json", "")
                    .replace("```", "")
                    .trim();

            return objectMapper.readValue(cleanJson, ComplaintAgentRecommendation.class);

        } catch (Exception e) {
            log.error("AI analysis failed for complaintNumber={}", complaint.getComplaintNumber(), e);

            return new ComplaintAgentRecommendation(
                    "AI analysis failed. Manual review required.",
                    "MEDIUM",
                    "GENERAL_BANKING",
                    "MEDIUM",
                    "Manual review required due to AI analysis failure.",
                    "AI could not analyze this complaint. Officer should review manually.",
                    "UNDER_REVIEW"
            );
        }
    }
}