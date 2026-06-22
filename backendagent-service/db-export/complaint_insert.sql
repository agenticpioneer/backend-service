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
-- Data for Name: complaint; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.complaint (complaint_id, complaint_number, request_id, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, complaint_status, agent_status, created_at) VALUES ('de785fea-4f77-49f7-8050-67728437597d', 'CMP-1781835810867', '86324858-4543-4294-9c12-450ad67ec2f5', 'Ramesh Kumar', '9876543210', 'ramesh.kumar@example.com', 'ABC Bank', 'BANK', 'UPI', 'UPI Transaction Failed - Amount Debited but Not Credited', 'On 18-June-2026 at approximately 10:15 AM, the customer initiated a UPI transfer of ₹5,000. The amount was successfully debited from the customer''s account, but the beneficiary has not received the funds. The transaction status is showing as pending/failed and the amount has neither been credited to the beneficiary nor refunded.', 'UPI20260618000123', NULL, 'REGISTERED', 'COMPLETED', '2026-06-19 07:53:30.867712');
INSERT INTO public.complaint (complaint_id, complaint_number, request_id, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, complaint_status, agent_status, created_at) VALUES ('e41627e1-15b6-4843-87cd-20a056b6f8a4', 'CMP-1781836132875', '9674d0cf-5f33-4c48-9733-1f1825704917', 'Ramesh Kumar', '9812345678', 'shivakumara.somashekara@gmail.com', 'ABC Bank', 'BANK', 'UPI', 'UPI Transaction Failed - Amount Debited but Not Credited', 'Customer attempted a UPI transfer of ₹5,000 on 18-June-2026 at 10:15 AM. The amount was debited from the account, but the beneficiary did not receive the funds and the amount has not been refunded.', 'UPI20260618000123', '2026-06-18', 'REGISTERED', 'COMPLETED', '2026-06-19 07:58:52.875338');
INSERT INTO public.complaint (complaint_id, complaint_number, request_id, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, complaint_status, agent_status, created_at) VALUES ('b388b7b6-68d5-420d-9708-f6aff583b682', 'CMP-1781852628415', '158ce556-54d1-45a6-a406-816344171c16', 'Sudarshan', '8904838108', 'sudarshanchowdaryt@gmail.com', 'HDFC', 'BANK', 'SAVINGS_ACCOUNT', 'Amount debited from account', 'Customer Sudarshan reports an amount of Rs. 400 debited from their HDFC Savings Account (Account number 72347343444). Complaint number registered is 7345433.', '7345433', NULL, 'REGISTERED', 'COMPLETED', '2026-06-19 12:33:48.419532');


--
-- PostgreSQL database dump complete
--


