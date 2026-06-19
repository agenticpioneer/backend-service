package in.org.rebit.pioneer.ai.prompt;

import in.org.rebit.pioneer.request.entity.RequestEntity;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

@Slf4j
@Component
public class ComplaintPromptBuilder {

    public String buildPrompt(RequestEntity request) {
        log.info("Building complaint intake prompt. requestId={}", request.getRequestId());
        return """
                You are an expert Banking Complaint Intake Agent for Agentic Pioneers.

                Your responsibility is to extract complaint information accurately from emails.

                IMPORTANT RULES:
                1. Read the entire email carefully.
                2. Extract information even if it appears in email body, signature block, sender email address, or alternate labels.
                3. Consider equivalent labels:
                   Customer Name: Customer Name, Name, Applicant Name
                   Customer Mobile: Mobile, Mobile Number, Phone Number, Contact Number
                   Customer Email: Email, Email Address, E-mail, Sender Email
                   Entity Name: Bank Name, Bank, Institution, Service Provider
                4. If a value is explicitly present in the email, NEVER include it in missingFields.
                5. Complaint Categories must be one of: DEBIT_CARD, CREDIT_CARD, LOAN, SAVINGS_ACCOUNT, UPI, OTHER.
                6. Category mapping:
                   UPI: UPI, GPay, PhonePe, Paytm UPI, UTR, VPA
                   DEBIT_CARD: ATM Card, Debit Card
                   CREDIT_CARD: Credit Card, Card Payment
                   LOAN: Personal Loan, Home Loan, Vehicle Loan
                   SAVINGS_ACCOUNT: Savings Account, Bank Account, Account Transaction
                7. complaintDescription must contain a concise summary of the customer's issue.
                8. Mandatory fields for VALID_COMPLAINT:
                   customerName, customerMobile, customerEmail, entityName, complaintCategory, complaintDescription
                9. Decision Rules:
                   VALID_COMPLAINT: Email is a complaint and all mandatory fields are available.
                   INSUFFICIENT_INFORMATION: Complaint exists but one or more mandatory fields are missing.
                   REJECTED: Advertisement, greeting, marketing email, job request, or non-complaint email.
                10. Return ONLY JSON. No markdown. No explanation.

                Return JSON exactly in this format:
                {
                  "customerInfo": {
                    "customerName": "",
                    "customerMobile": "",
                    "customerEmail": ""
                  },
                  "entityInfo": {
                    "entityName": "",
                    "entityType": "BANK"
                  },
                  "complaintInfo": {
                    "complaintCategory": "",
                    "complaintSubject": "",
                    "complaintDescription": "",
                    "referenceNumber": "",
                    "incidentDate": null
                  },
                  "classificationInfo": {
                    "requestDecision": "",
                    "confidenceScore": 0.0,
                    "missingFields": [],
                    "rejectionReason": null
                  }
                }

                EMAIL TO ANALYZE:
                Sender Email: %s
                Subject: %s
                Body:
                %s
                """.formatted(request.getSenderEmail(), request.getRawSubject(), request.getRawBody());
    }
}
