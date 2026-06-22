--
-- PostgreSQL database dump
--


-- Dumped from database version 18.4 (Homebrew)
-- Dumped by pg_dump version 18.4 (Homebrew)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: agent_decision_log; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('ab6f18bf-67f2-4baa-a3e6-a34d77eac142', '709875a2-057d-4169-8491-4ea8d77bc424', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 09:15:16.436352');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('aedd843b-9f3b-424f-8a76-39d2b90412fa', 'cfb1da14-90b5-4284-80db-f145964a5e47', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 09:15:20.917289');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('3fba88d0-5b4d-4453-b02f-9e8f965ba3c4', 'a4f18f74-0ee0-4288-b6a2-80e50e410275', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 09:15:25.110395');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('a6c97d37-24aa-47da-a891-7d81dca1aaae', '417431c3-140e-4bb3-b903-d32d4c311bc4', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 09:15:29.559216');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('12bb0d72-77a4-46c0-9d66-56278a41ebe4', 'e574b7a7-e9ff-45b7-bc95-47a2f23d3ad7', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 09:15:33.498581');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('9c301c0c-90c4-427c-8b54-ad977f3d749a', '93b5bba7-310c-44b3-bac4-44bccdf1bd16', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 09:15:37.686036');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('61d1d356-c2c4-4eb3-91d6-7defd2c6199f', 'c36512a2-d4aa-4ea8-a9b7-c821f3be7835', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 09:16:16.031914');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('277c2403-91d9-43d6-a7db-987bc3f31c57', '2b0ce5c4-110b-4dc6-b564-e7b406ea3de5', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 09:16:20.793392');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('92ba5976-be99-4416-99c3-5f2bd4980968', '0e2eb385-3f43-42f0-81c6-03955a137f27', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 12:19:00.517049');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('42eab6e2-0f13-4559-989e-9bc9cfe4c672', 'a9b84837-1e7d-4528-904d-2c08a4c9e05d', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 15:00:20.68383');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('e1b10b28-0d32-446d-9604-ff76caf1ae4d', '06d2440b-f5e6-4686-80a2-e00fabad9106', 'gemini-1.5-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 15:09:03.279073');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('1381424c-3419-4902-9124-1c8e9cc6ccab', 'be0233b7-2097-4698-89d6-3d70f93947e8', 'gemini-2.0-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 15:17:19.048654');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('02311e9b-f0c6-4465-8bb7-59aeeed93f68', '8f5bcf1d-522a-41ab-9b42-1cbd539ed374', 'gemini-2.0-flash', 'complaint-intake-v1', 'INSUFFICIENT_INFORMATION', 0.50, '{}', '2026-06-18 15:23:15.518269');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('bb019981-e236-44cf-9b75-c1bb721f0a35', '86324858-4543-4294-9c12-450ad67ec2f5', 'glm-4-7b-flash', 'v1', 'VALID_COMPLAINT', 0.00, '{
  "customerInfo": {
    "customerName": "Ramesh Kumar",
    "customerMobile": "9876543210",
    "customerEmail": "ramesh.kumar@example.com"
  },
  "entityInfo": {
    "entityName": "ABC Bank",
    "entityType": "BANK"
  },
  "complaintInfo": {
    "complaintCategory": "UPI",
    "complaintSubject": "UPI Transaction Failed - Amount Debited but Not Credited",
    "complaintDescription": "On 18-June-2026 at approximately 10:15 AM, the customer initiated a UPI transfer of ₹5,000. The amount was successfully debited from the customer''s account, but the beneficiary has not received the funds. The transaction status is showing as pending/failed and the amount has neither been credited to the beneficiary nor refunded.",
    "referenceNumber": "UPI20260618000123",
    "incidentDate": null
  },
  "classificationInfo": {
    "requestDecision": "VALID_COMPLAINT",
    "confidenceScore": 0.0,
    "missingFields": [],
    "rejectionReason": null
  }
}', '2026-06-19 07:53:30.859369');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('b392a512-eef6-4a70-b377-4d98d8b14119', '9152619b-8e11-4acb-8075-e2226040e2ff', 'glm-4-7b-flash', 'v1', 'REJECTED', 0.00, '{
  "customerInfo": {
    "customerName": "",
    "customerMobile": "",
    "customerEmail": "ramesh.kumar@example.com"
  },
  "entityInfo": {
    "entityName": "",
    "entityType": "BANK"
  },
  "complaintInfo": {
    "complaintCategory": "OTHER",
    "complaintSubject": "",
    "complaintDescription": "The email delivery status notification indicates a failure to deliver a message to the recipient due to a domain resolution error (example.com).",
    "referenceNumber": "",
    "incidentDate": null
  },
  "classificationInfo": {
    "requestDecision": "REJECTED",
    "confidenceScore": 0.0,
    "missingFields": [
      "customerName",
      "customerMobile",
      "entityName"
    ],
    "rejectionReason": "This is an automated delivery notification (mailer-daemon) regarding email delivery failure, not a banking complaint."
  }
}', '2026-06-19 07:54:37.077946');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('1fbc4a14-2fb5-48c5-8e0d-c98b549b6964', '3a97008a-03be-43de-89e6-7d103ac94235', 'glm-4-7b-flash', 'v1', 'REJECTED', 0.00, '{
  "customerInfo": {
    "customerName": "ramesh.kumar",
    "customerMobile": "",
    "customerEmail": "ramesh.kumar@example.com"
  },
  "entityInfo": {
    "entityName": "googlemail.com",
    "entityType": "BANK"
  },
  "complaintInfo": {
    "complaintCategory": "OTHER",
    "complaintSubject": "Delivery Status Notification (Failure)",
    "complaintDescription": "Delivery of message to ramesh.kumar@example.com failed due to domain example.com not being found or having a Null MX record.",
    "referenceNumber": "",
    "incidentDate": null
  },
  "classificationInfo": {
    "requestDecision": "REJECTED",
    "confidenceScore": 0.0,
    "missingFields": [],
    "rejectionReason": "Non-complaint technical email (Delivery Status Notification)."
  }
}', '2026-06-19 07:55:42.74368');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('5085fdec-655c-4d3b-855f-57331b8520c9', '213c2b54-0333-4692-9302-a62ebd565d21', 'glm-4-7b-flash', 'v1', 'REJECTED', 0.00, '{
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
    "complaintCategory": "OTHER",
    "complaintSubject": "",
    "complaintDescription": "Email delivery failure notification indicating the domain example.com could not be found.",
    "referenceNumber": "",
    "incidentDate": null
  },
  "classificationInfo": {
    "requestDecision": "REJECTED",
    "confidenceScore": 0.0,
    "missingFields": [
      "customerName",
      "customerMobile",
      "customerEmail",
      "entityName"
    ],
    "rejectionReason": "Non-complaint email: Delivery status notification failure."
  }
}', '2026-06-19 07:56:47.473164');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('a9748fa2-9465-4205-9309-21a2b98baac8', '9674d0cf-5f33-4c48-9733-1f1825704917', 'glm-4-7b-flash', 'v1', 'VALID_COMPLAINT', 1.00, '{
  "customerInfo": {
    "customerName": "Ramesh Kumar",
    "customerMobile": "9812345678",
    "customerEmail": "shivakumara.somashekara@gmail.com"
  },
  "entityInfo": {
    "entityName": "ABC Bank",
    "entityType": "BANK"
  },
  "complaintInfo": {
    "complaintCategory": "UPI",
    "complaintSubject": "UPI Transaction Failed - Amount Debited but Not Credited",
    "complaintDescription": "Customer attempted a UPI transfer of ₹5,000 on 18-June-2026 at 10:15 AM. The amount was debited from the account, but the beneficiary did not receive the funds and the amount has not been refunded.",
    "referenceNumber": "UPI20260618000123",
    "incidentDate": "2026-06-18"
  },
  "classificationInfo": {
    "requestDecision": "VALID_COMPLAINT",
    "confidenceScore": 1.0,
    "missingFields": [],
    "rejectionReason": null
  }
}', '2026-06-19 07:58:52.87251');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('f314ba71-1afa-4615-9472-d34a45209832', 'd797862f-c215-47e9-9398-e62c5028806c', 'glm-4-7b-flash', 'v1', 'INSUFFICIENT_INFORMATION', 0.80, '{
  "customerInfo": {
    "customerName": "Raghavendra",
    "customerMobile": "7018176339",
    "customerEmail": "raghvendracr1999@gmail.com"
  },
  "entityInfo": {
    "entityName": "",
    "entityType": "BANK"
  },
  "complaintInfo": {
    "complaintCategory": "UPI",
    "complaintSubject": "Complaint Regarding Failed UPI Transaction and Unsatisfactory Resolution",
    "complaintDescription": "Customer reported a failed UPI transaction where the amount was debited but the beneficiary did not receive the payment. The issue remains unresolved despite multiple follow-ups and an existing complaint reference number.",
    "referenceNumber": "",
    "incidentDate": null
  },
  "classificationInfo": {
    "requestDecision": "INSUFFICIENT_INFORMATION",
    "confidenceScore": 0.8,
    "missingFields": [
      "entityName",
      "referenceNumber",
      "incidentDate"
    ],
    "rejectionReason": null
  }
}', '2026-06-19 11:54:20.327585');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('89edff89-8bdf-4a9c-b2c7-bbd03b3af48c', 'c153e9ef-6519-49f1-b1ff-a71a2d795ff4', 'glm-4-7b-flash', 'v1', 'INSUFFICIENT_INFORMATION', 0.50, '{
  "customerInfo": {
    "customerName": "Raghu H",
    "customerMobile": "",
    "customerEmail": "raghvendracr1999@gmail.com"
  },
  "entityInfo": {
    "entityName": "",
    "entityType": "BANK"
  },
  "complaintInfo": {
    "complaintCategory": "CREDIT_CARD",
    "complaintSubject": "Credit Card Issue",
    "complaintDescription": "Customer is raising a complaint regarding unfair and unexplained charges deducted from their credit card account. They request a review, clarification, and reversal of the amount if incorrect.",
    "referenceNumber": "",
    "incidentDate": null
  },
  "classificationInfo": {
    "requestDecision": "INSUFFICIENT_INFORMATION",
    "confidenceScore": 0.5,
    "missingFields": [
      "customerMobile",
      "entityName"
    ],
    "rejectionReason": null
  }
}', '2026-06-19 12:19:13.369612');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('a2019aa1-27b7-4bd1-b5a5-174f122f6881', '13395800-e2d9-4b8e-92fb-2732912c39c0', 'glm-4-7b-flash', 'v1', 'VALID_COMPLAINT', 0.90, '{
  "customerInfo": {
    "customerName": "Sudarshan",
    "customerMobile": "",
    "customerEmail": "sudarshanchowdaryt@gmail.com"
  },
  "entityInfo": {
    "entityName": "HDFC",
    "entityType": "BANK"
  },
  "complaintInfo": {
    "complaintCategory": "SAVINGS_ACCOUNT",
    "complaintSubject": "Complaint regarding bank account debit",
    "complaintDescription": "Customer Sudarshan reports a debit of 400 to their HDFC bank account. Account number is 72347343444 and complaint number is 7345433.",
    "referenceNumber": "7345433",
    "incidentDate": null
  },
  "classificationInfo": {
    "requestDecision": "VALID_COMPLAINT",
    "confidenceScore": 0.9,
    "missingFields": [],
    "rejectionReason": null
  }
}', '2026-06-19 12:28:30.396057');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('eee98b47-65f6-4719-9ea4-05dce0550e84', '158ce556-54d1-45a6-a406-816344171c16', 'glm-4-7b-flash', 'v1', 'VALID_COMPLAINT', 1.00, '{
  "customerInfo": {
    "customerName": "Sudarshan",
    "customerMobile": "8904838108",
    "customerEmail": "sudarshanchowdaryt@gmail.com"
  },
  "entityInfo": {
    "entityName": "HDFC",
    "entityType": "BANK"
  },
  "complaintInfo": {
    "complaintCategory": "SAVINGS_ACCOUNT",
    "complaintSubject": "Amount debited from account",
    "complaintDescription": "Customer Sudarshan reports an amount of Rs. 400 debited from their HDFC Savings Account (Account number 72347343444). Complaint number registered is 7345433.",
    "referenceNumber": "7345433",
    "incidentDate": null
  },
  "classificationInfo": {
    "requestDecision": "VALID_COMPLAINT",
    "confidenceScore": 1.0,
    "missingFields": [],
    "rejectionReason": null
  }
}', '2026-06-19 12:33:48.407976');
INSERT INTO public.agent_decision_log (decision_id, request_id, model_name, prompt_version, decision, confidence_score, raw_response, created_at) VALUES ('8a71cf28-d014-44f2-bd16-0e653e66c5b8', 'dab0c87b-73bf-4e04-82d2-ab1904cf3db6', 'glm-4-7b-flash', 'v1', 'REJECTED', 0.00, '{
  "customerInfo": {
    "customerName": "",
    "customerMobile": "",
    "customerEmail": ""
  },
  "entityInfo": {
    "entityName": "GitGuardian",
    "entityType": "BANK"
  },
  "complaintInfo": {
    "complaintCategory": "OTHER",
    "complaintSubject": "SMTP credentials exposed on GitHub",
    "complaintDescription": "GitGuardian detected SMTP credentials exposed within the agenticpioneer/backend-service GitHub account.",
    "referenceNumber": "",
    "incidentDate": null
  },
  "classificationInfo": {
    "requestDecision": "REJECTED",
    "confidenceScore": 0.0,
    "missingFields": [
      "customerName",
      "customerMobile",
      "customerEmail",
      "complaintSubject",
      "referenceNumber"
    ],
    "rejectionReason": "Not a banking complaint"
  }
}', '2026-06-19 13:25:03.622432');


--
-- PostgreSQL database dump complete
--


