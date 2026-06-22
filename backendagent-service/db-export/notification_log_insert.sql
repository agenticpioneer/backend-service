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
-- Data for Name: notification_log; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('ca5e991c-48b4-43d8-a997-daa4f4f33f48', '579fb2f8-9848-4fad-bb76-37b83e85ae76', 'youremail@example.com', 'Test', 'Hello from test endpoint', 'FAILED', 'Authentication failed', NULL, '2026-06-18 08:51:20.069336');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('9ca9d53e-d675-4479-9c2c-26dcf857ad46', '52b18659-d7fb-45c4-b1dc-1553fa6b6f6c', 'shivkumara.somashekara@gmail.com', 'Test', 'Hello from test endpoint', 'FAILED', 'Authentication failed', NULL, '2026-06-18 08:52:31.905305');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('94bc23af-6a61-4813-8906-7c0ab210fc2c', 'c7f03cd6-e130-46b3-879c-f177c35134b4', 'shivakumara.somashekara@gmail.com', 'Testing App', ' http://localhost:8080/swagger-ui.html   ', 'FAILED', 'Authentication failed', NULL, '2026-06-18 08:59:21.185519');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('2f1a2b3c-c791-42ff-a5fb-3cf2bf635d4f', '728ef07d-ed27-4339-925e-532227af78a2', 'shivakumara.somashekara@gmail.com', 'Testing App', ' http://localhost:8080/swagger-ui.html   ', 'FAILED', 'Authentication failed', NULL, '2026-06-18 09:10:56.82093');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('d5f88f9c-9dbe-4833-8dee-5560674ecdbe', '709875a2-057d-4169-8491-4ea8d77bc424', 'no-reply@google.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 09:15:20.907364', '2026-06-18 09:15:16.441727');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('7ab07a3b-add2-4ba2-bc6e-2f420fc99cad', 'cfb1da14-90b5-4284-80db-f145964a5e47', 'noreply@github.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 09:15:25.103598', '2026-06-18 09:15:20.919073');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('fae85767-e596-4ebf-bbd0-b3acd007efb5', 'a4f18f74-0ee0-4288-b6a2-80e50e410275', 'noreply@github.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 09:15:29.554778', '2026-06-18 09:15:25.112178');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('1c2049e4-0985-469a-9c1c-6d74918b3d1e', '417431c3-140e-4bb3-b903-d32d4c311bc4', 'no-reply@accounts.google.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 09:15:33.49311', '2026-06-18 09:15:29.560964');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('116a5836-5531-49fa-b5ee-03063423995b', 'e574b7a7-e9ff-45b7-bc95-47a2f23d3ad7', 'no-reply@accounts.google.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 09:15:37.680567', '2026-06-18 09:15:33.500495');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('5cbf253a-52ea-460c-a021-9e81100553f3', '93b5bba7-310c-44b3-bac4-44bccdf1bd16', 'shivakumara.somashekara@gmail.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 09:15:42.026908', '2026-06-18 09:15:37.687825');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('aa9ddba6-5171-4893-93b5-52560b99f6a6', 'c36512a2-d4aa-4ea8-a9b7-c821f3be7835', 'mailer-daemon@googlemail.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 09:16:20.764493', '2026-06-18 09:16:16.034002');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('9dc80d11-e9b2-4c1b-a12b-dceae800c290', '2b0ce5c4-110b-4dc6-b564-e7b406ea3de5', 'mailer-daemon@googlemail.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 09:16:25.222641', '2026-06-18 09:16:20.795331');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('d704c4ab-4ca3-4ccd-b500-29603e8329c1', '0e2eb385-3f43-42f0-81c6-03955a137f27', 'raghvendracr1999@gmail.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 12:19:05.804014', '2026-06-18 12:19:00.522106');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('9a2555d1-4ef4-4c6b-9580-21bc3560a1f9', 'a9b84837-1e7d-4528-904d-2c08a4c9e05d', 'shivakumara.s2427@gmail.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 15:00:25.88509', '2026-06-18 15:00:20.688989');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('08c229ae-b154-4097-852a-c8ce93d66fa9', '06d2440b-f5e6-4686-80a2-e00fabad9106', 'shivakumara.s2427@gmail.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 15:09:08.101837', '2026-06-18 15:09:03.284174');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('b5e0524f-f169-4165-8a8b-eed35ce5bd4d', 'be0233b7-2097-4698-89d6-3d70f93947e8', 'raghvendracr1999@gmail.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 15:17:23.687852', '2026-06-18 15:17:19.054668');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('ace8ecfa-3b42-4f16-82e5-585eb49c1c32', '8f5bcf1d-522a-41ab-9b42-1cbd539ed374', 'shivakumara.somashekara@gmail.com', 'Additional information required for your complaint', 'We need more information to register your complaint. Missing fields: ["manualReviewRequired"]', 'SENT', NULL, '2026-06-18 15:23:20.12224', '2026-06-18 15:23:15.527694');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('24458026-2599-4961-b64c-ea90f9b2f761', '86324858-4543-4294-9c12-450ad67ec2f5', 'ramesh.kumar@example.com', 'Complaint Registered - CMP-1781835810867', 'Your complaint has been registered successfully.
Complaint ID: CMP-1781835810867', 'SENT', NULL, '2026-06-19 07:53:35.729013', '2026-06-19 07:53:30.881081');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('7c7610ad-ef2f-4b51-a650-83c2acd76c2a', '9152619b-8e11-4acb-8075-e2226040e2ff', 'ramesh.kumar@example.com', 'Request Rejected', 'Your email could not be registered as a complaint. Reason: This is an automated delivery notification (mailer-daemon) regarding email delivery failure, not a banking complaint.', 'SENT', NULL, '2026-06-19 07:54:41.573496', '2026-06-19 07:54:37.089752');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('3210e048-4aee-45c1-b55b-c54018bf84ea', '3a97008a-03be-43de-89e6-7d103ac94235', 'ramesh.kumar@example.com', 'Request Rejected', 'Your email could not be registered as a complaint. Reason: Non-complaint technical email (Delivery Status Notification).', 'SENT', NULL, '2026-06-19 07:55:46.404532', '2026-06-19 07:55:42.758612');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('148ae52c-b24d-4e4d-b08b-470597357a22', '213c2b54-0333-4692-9302-a62ebd565d21', 'mailer-daemon@googlemail.com', 'Request Rejected', 'Your email could not be registered as a complaint. Reason: Non-complaint email: Delivery status notification failure.', 'SENT', NULL, '2026-06-19 07:56:51.261249', '2026-06-19 07:56:47.489089');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('5a0e2b32-f51e-48ea-9b22-cfd61fc9d6f2', '9674d0cf-5f33-4c48-9733-1f1825704917', 'shivakumara.somashekara@gmail.com', 'Complaint Registered - CMP-1781836132875', 'Your complaint has been registered successfully.
Complaint ID: CMP-1781836132875', 'SENT', NULL, '2026-06-19 07:58:57.369757', '2026-06-19 07:58:52.879524');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('1ec1f6b5-8c2b-4daf-93f6-d46427ca32f7', 'd797862f-c215-47e9-9398-e62c5028806c', 'raghvendracr1999@gmail.com', 'Additional Information Required', 'We need more information to register your complaint. Missing fields: ["entityName"]', 'SENT', NULL, '2026-06-19 11:54:25.565167', '2026-06-19 11:54:20.340339');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('dff035f0-9f2e-4095-8c18-e03715c01330', NULL, 'raghvendracr1999@gmail.com', 'Reserve Bank of India - Additional Information Required', 'Dear Raghu H,

Thank you for contacting the Reserve Bank of India Complaint Management System.

We reviewed your email. It appears to be related to a complaint, but we are unable to register it because some required information is missing.

Please reply to this email with the below details:

- Mobile number
- Bank or entity name

Once we receive the above information, we will proceed with registering your complaint.

Otherwise please visit our CMS portal for easy way of reporting complaint.

Regards,
Reserve Bank of India
Complaint Management System
', 'SENT', NULL, '2026-06-19 12:19:25.374031', '2026-06-19 12:19:13.382373');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('a173a6cf-ad43-4096-bf03-d3faa33427ea', NULL, 'sudarshanchowdaryt@gmail.com', 'Reserve Bank of India - Additional Information Required', 'Dear Sudarshan,

Thank you for contacting the Reserve Bank of India Complaint Management System.

We reviewed your email. It appears to be related to a complaint, but we are unable to register it because some required information is missing.

Please reply to this email with the below details:

- Mobile number

Once we receive the above information, we will proceed with registering your complaint.

Otherwise please visit our CMS portal for easy way of reporting complaint.

Regards,
Reserve Bank of India
Complaint Management System
', 'SENT', NULL, '2026-06-19 12:28:35.016755', '2026-06-19 12:28:30.402098');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('deeb008c-e8af-4caf-be15-6f8199fdfa75', NULL, 'sudarshanchowdaryt@gmail.com', 'Reserve Bank of India - Complaint Registered Successfully', 'Dear Sudarshan,

Thank you for raising your complaint with the Reserve Bank of India Complaint Management System.

Your complaint has been registered successfully.

Complaint ID: CMP-1781852628415

You can track the status of your complaint using the below link:
http://localhost:4200/complaint/track?complaintId=CMP-1781852628415

Please keep the Complaint ID for future reference.

Regards,
Reserve Bank of India
Complaint Management System
', 'SENT', NULL, '2026-06-19 12:33:52.60047', '2026-06-19 12:33:48.432886');
INSERT INTO public.notification_log (notification_id, request_id, to_email, subject, body, status, error_message, sent_at, created_at) VALUES ('4b346695-ed51-4a05-8362-b59ab215e8c3', NULL, 'security@getgitguardian.com', 'Reserve Bank of India - Request Could Not Be Registered', 'Dear Customer,

Thank you for contacting the Reserve Bank of India Complaint Management System.

Based on our review, your email could not be registered as a complaint because it does not appear to be related to a valid complaint request.

Reason:
Not a banking complaint

If you intended to raise a complaint, please send a new email with the following details:
- Customer name
- Mobile number
- Email address
- Bank or entity name
- Complaint category
- Complaint description

Otherwise please visit our CMS portal for easy way of reporting complaint.


Regards,
Reserve Bank of India
Complaint Management System
', 'SENT', NULL, '2026-06-19 13:25:09.516513', '2026-06-19 13:25:03.656475');


--
-- PostgreSQL database dump complete
--


