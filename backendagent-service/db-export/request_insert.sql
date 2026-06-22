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
-- Data for Name: request; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('709875a2-057d-4169-8491-4ea8d77bc424', 'EMAIL', 'no-reply@google.com', 'Agentic, review your Google Account settings', 'Hi Agentic,

Welcome to Google on your new PC. Here are a few tips to get you started.

Control your account

Choose what''s right for you. Review and adjust your privacy and security  
settings any time

Continue  
<https://c.gle/AOPyDKTtXGWcO7AHi8WTRexPnVcpTVUzGeYPR3JBdbbZAkPWDG8cHVHNRmhZPN8OyS3xft22TzblpaHQfsOYl8BYHcyv9xI_xHPMqryAQywrpRvmaJCKtXfxYNLehd7yFDv9Ff5Be3pa0SRNSFRFcVqFXNA6nJsxeKXJ8Fm8SQ7bWvAmSeUrXxurM671df3E1F-QQD0GNZ8cfsONQMReZrqTyi2OQPo>

Browse the web using Google Chrome

Choose Chrome, the browser by Google

Chrome updates every 4 weeks, so you can get the latest safety features and  
fixes, protecting you from security threats like malware or phishing

Get Chrome  
<https://c.gle/AOPyDKSERhXkd9Q8ujWenhvtYN8Um8gUU6FUvDVFLgFmd46o0BMg3zM16XB_q4LwYuIsHFdYE-TB-bmbxNsY2Ai0HJQGJDEKT0GFRkRzfd-fiuVaIOf0eY48s4hLR2_VRRN8C_uy07Xic77ZWgvwCBb5iCeJrZKEe8O2ZYnR3up3cHiddQUkG7NRnkLf2PtlHU4H-6cVNRFGYcD8pzhapgRpKyV5d0Z6ZD6K3v7vzljLUrwkZnEPK-sZuZoJA8IGsoymmrceJMuH3jvx9AFqOUJkronHqlJB-w>

Get the most out of your Google Account

We''ll send you personalized tips, news and recommendations from Google

Yes, keep me updated  
<https://c.gle/AOPyDKSxZF5jOR_zLh3KPZK5zxxOT5ogMRARtiiLEj0EeveviSUeekG5F-P6cCrBTXHwl3DScpjQvMptMgh4_C89_seYTaATZpallABWhk_uiH8jdJsRQ3Zn6Zpa8J_Jp6hPXwCQNqOYC5UaKzg6xibGwcXkqxVO7eqsqYgRrHrPqjHor4jSZ2qkzIc7bvgTF1paUTKrjDiPD6EnidHQnfihuqIpPb3zU9sIY0oBzgd_cKzNpt_s5-sEJub9_RO7WinigU1l6IPrqy4nOXzX1RkRpiPy5J_311LfkAc8hnWG6zABNlMv0pjqZQxeUfiILwB720B1RXhpDyVrrsULER70TEM7SzZOXCNR1v2r-ymeX8pjMlw0ktb2GR8QPezsAazM9CjZ7gR6uHMVCrS1h8D1ENeRJ5xlRzZjLGzd_NxD6lBqPIjSwBEd8eWZ4nvm7tNRaKmDbTsYjORicSE1-RDnmvlXhN6hj5Zpph1HOhf0itkQ2-5XddBOnm-gr3Yk4yOMErhfu7gFzaFvQ91KxmUJBOVgRQO43UgUWqL0j9iGJgNsFf5oyLUqNJEgat_ast5P20U>

This email was sent to agenticpioneer@gmail.com <agenticpioneer@gmail.com>  
because you recently signed into your Google Account on your Mac device. If  
you do not wish to receive emails to help you set up your device with  
Google when you sign into your account on the device for the first time,  
please unsubscribe  
<https://c.gle/AOPyDKQE51CsfiDwxmf5ZvQzWN7QBMcHX6VdkVbx2V-7sb331SamHabvIrrgGVLQS-VG_3M6d6tLzwcfPvJ0hgjKgxoEnPxOFJGq1GXxlOG5XBgyxHJLgH9oLWHpnCVXZuzzTziNqXe3FlAB37c9drpOeSWvsZUZDA96hj69s4j2GyuNlU9z6lHu4Qc3fC68REkN0uK10qv-n2S1XLECdVTnu6u-Sh2_5GJj2AKiLOl6XvDL72REQ6GERq-PGxuq35CNGZEnuhKvlW12WfhB8q_ZMgXyzAvq-TTa6y6ykFZRGNrhyxo5rH-ERbSH9IjQD5YZWCxtiBR3k8DzBzu_p2eTMxHh0aqM_25JNF1AcTNbko21E5csuCTyc4fjxebrmCTPwy8aYQLvQfsVijt9Q2_TFn-QW1tY_mwADgnbKg399DAPvDOQGP0qNz99lV8KL_T2waqSqp-eGUP_FS_TtAnL1SwLUKupabe_QH87XffzBM7kxbOMjDRKWyHsT7BuBZltkQv6bbf8eJ6UgjB3E8Jq93U97cVvEjNeZdzVC81DZs015teL8jUFvC-1CNs2qXS350FT>.

© 2026 Google LLC 1600 Amphitheatre Parkway, Mountain View, CA 94043

 
 
 
 Finish setting up your device 
 
 
 
 
 
 
 
 
 
 
  table td { border-collapse: collapse; } * { -ms-text-size-adjust: 100%; -moz-text-size-adjust: 100%; -o-text-size-adjust: 100%; -webkit-text-size-adjust: 100%; } img + div {display:none; display:none !important;}  
 
/* Potrait for Pixel2 */
@media only screen and (min-width: 411px) and (max-width: 412px) and (orientation:portrait){
.head_cls {font-size: 22px !important;}
.subhead_cls{font-size: 18px !important;}
.headline_cls{font-size: 20px !important;}
.subheadline_cls{font-size: 16px !important;}
.cta_btn{font-size: 16px !important;}
.cta_btn_new{font-size: 16px !important; line-height:24px !important;}
.footer_address{font-size: 14px !important;}
}
.table_bg_new {
background: transparent !important;
}
/*-- portrait for iphone */
@media only screen and (device-width: 375px) and (orientation:portrait){
.head_cls {font-size: 22px !important;}
.subhead_cls{font-size: 18px !important;}
.headline_cls{font-size: 20px !important;}
.subheadline_cls{font-size: 16px !important;}
.cta_btn{font-size: 16px !important;}
.cta_btn_new{font-size: 16px !important; line-height:24px !important;}
.footer_address{font-size: 14px !important;}
}
/*-- Landscape for iPhone --*/
@media only screen and (device-width: 375px) and (orientation:landscape){
.head_cls {font-size: 22px !important;}
.subhead_cls{font-size: 18px !important;}
.headline_cls{font-size: 20px !important;}
.subheadline_cls{font-size: 16px !important;}
.cta_btn{font-size: 16px !important;}
.cta_btn_new{font-size: 16px !important; line-height:24px !important;}
.footer_address{font-size: 14px !important;}
}
@media only screen and (max-width: 900px){
table {
width: 100% !important;
min-width: 100% !important;
max-width:100% !important;
}
td.spacing {
padding: 0 0px 0px 0px !important;
}
.spacing.spacing_top {
padding-top: 8px !important;
padding-bottom: 0px !important;
}
.table_box_gap {
height: 8px !important;
line-height: 8px !important;
}
.footer_mob_spc{
padding: 20px 10px 15px 10px !imporatnt;
}
.footer_texts.footer_address.footer_anchor {
padding: 0px 0px 32px 0px !important;
}
}
 
 
:root {
color-scheme: light dark;
supported-color-schemes: light dark;
}
@media (prefers-color-scheme: dark ) {
/* Custom Dark Mode Font Colors */
td, span, h1, h2, h3, h4, h5, h6, h7, p, div {
color: #ffffff !important;}
div, table, td { background-color: transparent !important; }
body { background-color: #3C4043 !important; }
a {color: #1A73E8 !important;}
.cta_btn_new{
background-color: #1A73E8 !important;
}
.body_wrapper {background-color: #3C4043 !important; }
table.dark_mode_class, td.head_cls, td.subhead_cls{
background-color: #3c4043 !important;
}
body { background-color: #000 !important; }
td.dark_mode_class{
background-color: #3c4043 !important;
}
td.main_table{
background-color: #000 !important;
}
td.main_table > table {
background: #000 !important;
}
table.footer_dark_bg {
background: #000 !important;
}
table.footer_dark_bg .footer_main{
background: #000 !important;
}
table.footer_dark_bg .footer_main > table{
background: #000 !important;
}
td.footer_texts.footer_address {
background: #000 !important;
}
}
 
 
.footer_anchor{
color: #9AA0A6 !important;
}
.footer_anchor a{
color: #9AA0A6 !important;
white-space: normal !important;
}
.footer_anchor span {
color: #9AA0A6 !important;
}
 
 
.mobile_only { display:none; font-size:0px; line-height:0; height:0px; max-height:0px; overflow:hidden; }
 
 
@media screen and (max-width:900px){
table, td {width:100% !important; max-width:100% !important;}
table{
min-width: 100% !important;
}
.footer_main{padding-bottom:0px !important;}
.main_table{width:100% !important; padding: 0px 8px !important;}
.footer_anchor a{
color: #9AA0A6 !important;
white-space: normal !important;
word-break: break-word !important;
}
}
@media screen and (min-width:481px) and (max-width: 950px) and (orientation: landscape) {
table, td {
width:100% !important; max-width:100% !important;
}
table{
min-width: 100% !important;
}
.main_table {padding: 0px 8px !important;}
}
 
 
 
html, body, table, tr, td, div{
font-family: Arial, sans-serif !important;
}
 
 
 
 
 
 
 96 
 
 
 
 
 
 Hi Agentic, Welcome to Google on your new PC. Here are a few of tips to get you started. 
 
&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp; &zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;&zwnj;&nbsp;
  &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; 
 
 
   
 
    
   
 
 
 
 
 
 
 
 
 
 
 
 Hi Agentic, 
 
 
 Welcome to Google on your new PC.  Here are a few tips to get you started. 
 
 
 
  &nbsp;  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 Control your account 
 
 
 Choose what''s right for you. Review and adjust your privacy and security settings any time 
 
 
 
 
 
 
 
 Continue 
 
 Continue 
 
  
 
 
    
  
Continue
  
    
  
 
 
 
 
 
 
  &nbsp;  
 
 
 
 
 
 
 
 
 Choose Chrome, the browser  by Google  
 
 
 Chrome updates every 4 weeks, so you can get the latest safety features and fixes, protecting you from security threats like malware or phishing 
 
 
 
 
 
 
 
 Get Chrome 
 
 Get Chrome 
 
  
 
 
    
  
Get Chrome
  
    
  
 
 
 
 
 
 
  &nbsp;  
 
 
 
 
 
 
 
 
 Get the most out of your  Google Account 
 
 
 
 We''ll send you personalized tips, news and recommendations from Google
 
 
 
 
 
 
 
 
 Yes, keep me updated 
 
 Yes, keep me updated
 
 
  
 
 
    
  
Yes, keep me updated
  
    
  
 
 
 
 
 
 
  &nbsp;  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
This email was sent to   agenticpioneer@gmail.com  because you recently signed into your Google Account on your  Mac  device. If you do not wish to receive emails to help you set up your device with Google when you sign into your account on the device for the first time, please   unsubscribe .
 
 
 
 
 &copy; 2026 Google LLC 1600 Amphitheatre Parkway, Mountain View, CA 94043 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
&nbsp;', NULL, NULL, 'no-reply@google.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 09:14:51.930143', '2026-06-18 09:14:51.930143', '2026-06-18 09:15:16.436116');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('cfb1da14-90b5-4284-80db-f145964a5e47', 'EMAIL', 'noreply@github.com', 'GitHub Copilot: What’s in your free plan 🤖', 'You now have access to GitHub Copilot.

This email outlines what’s included in your free plan with GitHub Copilot and how to start using it in your editor and on github.com.
Copilot Free includes access to frontier AI models from OpenAI and Anthropic with monthly usage limits.

Get started with Copilot >: https://github.com/copilot

What''s included:

* 50 agent mode requests a month: Use agent mode to debug issues, refactor code, and work through tasks in real time.
* Model choice: Access frontier models from Anthropic and OpenAI.
* Custom instructions: Guide Copilot''s responses with your preferred style, conventions, or constraints.
* MCP integrations: Integrate your tools and services using MCP servers. The GitHub MCP Server is available by default.
* Work in your preferred IDE: Available in VS Code, Visual Studio, Xcode, JetBrains, Neovim, Azure Data Studio, Eclipse, and Raycast.
* 2,000 code completions a month: Inline, context-aware code suggestions based on your repository and editor workspace.

Not sure where to start? Try these Copilot Chat prompts >: https://docs.github.com/en/copilot/example-prompts-for-github-copilot-chat

Copilot Settings

Telemetry in your free version of GitHub Copilot is currently enabled. By default, code suggestions that match public code,
including code references in the VS Code and github.com experience, are allowed. You can adjust both telemetry and code suggestion settings in: https://github.com/settings/copilot.

Privacy policy: https://docs.github.com/articles/github-privacy-statement
Terms of use: https://github.com/customer-terms/github-copilot-product-specific-terms
Contact us: https://github.com/contact

 
 
   
     
     
      
    
   
   
     
       
         
           
             
   
     
               
   
     
       &#160; 
     
   
 

               
                 
                   
                     
                     
                      

                     
                   
                 
               
               
   
     
       &#160; 
     
   
 

 
   
 
             
               
                 
                   
                     
                       
                         
   
     
                            

   
     
   

   
   
     
      
     
   
     
       
       
  You now have access to GitHub Copilot.
 

 
  This email outlines what&#8217;s included in your free plan with GitHub Copilot and how to start using it in your editor and on  github.com . Copilot Free includes access to frontier AI models from OpenAI and Anthropic with monthly usage limits.
 

 
   
     
       
         
           
               Get started with Copilot 
           
         
       
     
   
 


 
   What&#8217;s included: 
 

 
   
     50 agent mode requests a month: 
    Use agent mode to debug issues, refactor code, and work through tasks in real time.
   
   
     Model choice: 
    Access frontier models from Anthropic and OpenAI.
   
   
     Custom instructions: 
    Guide Copilot''s responses with your preferred style, conventions, or constraints.
   
   
     MCP integrations: 
    Integrate your tools and services using MCP servers. The GitHub MCP Server is available by default.
   
   
     Work in your preferred IDE: 
    Available in VS Code, Visual Studio, Xcode, JetBrains, Neovim, Azure Data Studio, Eclipse, and Raycast.
   
   
     2,000 code completions a month: 
    Inline, context-aware code suggestions based on your repository and editor workspace.
   
 

 
  Not sure where to start?
 
 
   
     
       
         
           
               Try these Copilot Chat prompts 
           
         
       
     
   
 


 
   Copilot Settings 
   
   
    Telemetry in your free version of GitHub Copilot is currently enabled. By default, code suggestions that match
    public code, including code references in the VS Code and github.com experience, are allowed. You can adjust both
    telemetry and code suggestion settings in  Copilot Settings .
   
 

 
        
     
   
 

     
   
 

 
   
 
                       
                     
                   
                 
               
             


             
   
     
               
   
     
       &#160; 
     
   
 

                   
                       Privacy policy  &#12539;
                       Terms of use  &#12539;
                       Contact us  
                   
               
   
     
       &#160; 
     
   
 

                
 
   
 
             
   
     
   
   
     
       &#160; 
     
   
 

   GitHub, Inc. &#12539;88 Colin P Kelly Jr Street &#12539;San Francisco, CA 94107 
 
   
 

           
         
       
     
     
     &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160;', NULL, NULL, 'noreply@github.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 09:14:55.013191', '2026-06-18 09:14:55.013191', '2026-06-18 09:15:20.917147');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('a4f18f74-0ee0-4288-b6a2-80e50e410275', 'EMAIL', 'noreply@github.com', '[GitHub] A fine-grained personal access token has been added to your account', 'Hey agenticpioneer!

A fine-grained personal access token (agenticpioneer) was recently added to your account. Visit https://github.com/settings/personal-access-tokens/15916652 for more information.
To see this and other security events for your account, visit https://github.com/settings/security-log

If you run into problems, please contact support by visiting https://github.com/contact

Thanks,
The GitHub Team


 
 
   
     
     
      
    
   
   
     
       
         
           
             
   
     
               
   
     
       &#160; 
     
   
 

               
                 
                   
                     
                     
                         @agenticpioneer , a personal access token was created on your account.

                     
                   
                 
               
               
   
     
       &#160; 
     
   
 

 
   
 
             
               
                 
                   
                     
                       
                         
   
     
                          
 
   
     
      
   
   
     
       
     Hey  agenticpioneer ! 

     A fine-grained personal access token ( agenticpioneer ) was recently added to your account. 

     
   
     
       &#160; 
     
   
 


     
   
     
       
         
           
               View your token 
           
         
       
     
   
 

 
        
     
   
 

     
   
 

 
   
 
                       
                     
                   
                 
               
             


             
   
     
               
   
     
       &#160; 
     
   
 

                   
                       Your security audit log  &#12539;
                       Contact support  
                   
               
   
     
       &#160; 
     
   
 

                
 
   
 
             
   
     
   
   
     
       &#160; 
     
   
 

   GitHub, Inc. &#12539;88 Colin P Kelly Jr Street &#12539;San Francisco, CA 94107 
 
   
 

           
         
       
     
     
     &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160; &#160;', NULL, NULL, 'noreply@github.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 09:14:57.672704', '2026-06-18 09:14:57.672704', '2026-06-18 09:15:25.110174');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('417431c3-140e-4bb3-b903-d32d4c311bc4', 'EMAIL', 'no-reply@accounts.google.com', '2-Step Verification turned on', '[image: Google]
2-Step Verification turned on


agenticpioneer@gmail.com

Your Google Account agenticpioneer@gmail.com is now protected with 2-Step
Verification. When you sign in on a new or untrusted device, you’ll need
your second factor to verify your identity.

*Don''t get locked out!*
You can add a backup phone or get backup codes to use when you don’t have
your second factor with you.
You can review your 2SV settings
<https://accounts.google.com/AccountChooser?Email=agenticpioneer@gmail.com&continue=https://myaccount.google.com/signinoptions/twosv?rfn%3D16%26rfnc%3D1%26eid%3D6883160907906880328%26et%3D0>
to make changes.
You can also see security activity at
https://myaccount.google.com/notifications
You received this email to let you know about important changes to your
Google Account and services.
© 2026 Google LLC, 1600 Amphitheatre Parkway, Mountain View, CA 94043, USA

      .awl a {color: #FFFFFF; text-decoration: none;} .abml a {color: #000000; font-family: Roboto-Medium,Helvetica,Arial,sans-serif; font-weight: bold; text-decoration: none;} .adgl a {color: rgba(0, 0, 0, 0.87); text-decoration: none;} .afal a {color: #b0b0b0; text-decoration: none;} @media screen and (min-width: 600px) {.v2sp {padding: 6px 30px 0px;} .v2rsp {padding: 0px 10px;}} @media screen and (min-width: 600px) {.mdv2rw {padding: 40px 40px;}}                           2-Step Verification turned on         agenticpioneer@gmail.com        Your Google Account agenticpioneer@gmail.com is now protected with 2-Step Verification. When you sign in on a new or untrusted device, you’ll need your second factor to verify your identity.   Don''t get locked out!  You can add a backup phone or get backup codes to use when you don’t have your second factor with you. You can  review your 2SV settings   to make changes.  You can also see security activity at  https://myaccount.google.com/notifications      You received this email to let you know about important changes to your Google Account and services.  &copy; 2026 Google LLC,  1600 Amphitheatre Parkway, Mountain View, CA 94043, USA', NULL, NULL, 'no-reply@accounts.google.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 09:15:00.030093', '2026-06-18 09:15:00.030093', '2026-06-18 09:15:29.559038');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('e574b7a7-e9ff-45b7-bc95-47a2f23d3ad7', 'EMAIL', 'no-reply@accounts.google.com', 'Security alert', '[image: Google]
App password created to sign in to your account


agenticpioneer@gmail.com
If you didn''t generate this password for Agentic pioneer, someone might be
using your account. Check and secure your account now.
Check activity
<https://accounts.google.com/AccountChooser?Email=agenticpioneer@gmail.com&continue=https://myaccount.google.com/alert/nt/1781747967963?rfn%3D20%26rfnc%3D1%26eid%3D-3312407770158936313%26et%3D0>
You can also see security activity at
https://myaccount.google.com/notifications
You received this email to let you know about important changes to your
Google Account and services.
© 2026 Google LLC, 1600 Amphitheatre Parkway, Mountain View, CA 94043, USA

      .awl a {color: #FFFFFF; text-decoration: none;} .abml a {color: #000000; font-family: Roboto-Medium,Helvetica,Arial,sans-serif; font-weight: bold; text-decoration: none;} .adgl a {color: rgba(0, 0, 0, 0.87); text-decoration: none;} .afal a {color: #b0b0b0; text-decoration: none;} @media screen and (min-width: 600px) {.v2sp {padding: 6px 30px 0px;} .v2rsp {padding: 0px 10px;}} @media screen and (min-width: 600px) {.mdv2rw {padding: 40px 40px;}}                           App password created to sign in to your account         agenticpioneer@gmail.com       If you didn''t generate this password for Agentic pioneer, someone might be using your account. Check and secure your account now.  Check activity    You can also see security activity at  https://myaccount.google.com/notifications      You received this email to let you know about important changes to your Google Account and services.  &copy; 2026 Google LLC,  1600 Amphitheatre Parkway, Mountain View, CA 94043, USA', NULL, NULL, 'no-reply@accounts.google.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 09:15:03.795009', '2026-06-18 09:15:03.795009', '2026-06-18 09:15:33.498429');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('93b5bba7-310c-44b3-bac4-44bccdf1bd16', 'EMAIL', 'shivakumara.somashekara@gmail.com', 'Upi amount debited but teansaction failed', 'Dear Support Team,


I would like to raise a complaint regarding a failed UPI transaction.


On 18-June-2026 at approximately 10:15 AM, I attempted to transfer ₹5,000
through UPI. The amount was debited from my account, but the beneficiary
did not receive the funds.


Customer Name: Ramesh Kumar


Mobile Number: 9876543210


Email Address: ramesh.kumar@example.com


Bank Name: ABC Bank


UPI ID: ramesh@upi


Transaction Reference Number (UTR): UPI20260618000123


Transaction Date: 18-June-2026


Transaction Amount: ₹5,000


Issue Description:
The transaction status is showing as failed/pending. The amount has been
debited from my account but has not been credited to the beneficiary or
refunded.


I request you to investigate this issue and provide a resolution at the
earliest.


Regards,


Ramesh Kumar


Mobile: 9876543210


Email: ramesh.kumar@example.com

  

 Dear Support Team, 
   
 I would like to raise a complaint regarding a failed UPI transaction. 
   
 On 18-June-2026 at approximately 10:15 AM, I attempted to transfer ₹5,000 through UPI. The amount was debited from my account, but the beneficiary did not receive the funds. 
   
 Customer Name: Ramesh Kumar 
   
 Mobile Number: 9876543210 
   
 Email Address:  ramesh.kumar@example.com  
   
 Bank Name: ABC Bank 
   
 UPI ID: ramesh@upi 
   
 Transaction Reference Number (UTR): UPI20260618000123 
   
 Transaction Date: 18-June-2026 
   
 Transaction Amount: ₹5,000 
   
 Issue Description: 
The transaction status is showing as failed/pending. The amount has been debited from my account but has not been credited to the beneficiary or refunded. 
   
 I request you to investigate this issue and provide a resolution at the earliest. 
   
 Regards, 
   
 Ramesh Kumar 
   
 Mobile: 9876543210 
   
 Email:  ramesh.kumar@example.com', NULL, NULL, 'shivakumara.somashekara@gmail.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 09:15:06.267143', '2026-06-18 09:15:06.267143', '2026-06-18 09:15:37.685895');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('c36512a2-d4aa-4ea8-a9b7-c821f3be7835', 'EMAIL', 'mailer-daemon@googlemail.com', 'Delivery Status Notification (Failure)', '** Message blocked **

Your message to noreply@github.com has been blocked. See technical details below for more information.

Learn more here: https://support.google.com/a/answer/172179

The response from the recipient enterprise administrator was:
The user or domain that you are sending to (or from) has a policy that prohibited the mail that you sent. Please contact your domain administrator for further details. For more information, go to https://support.google.com/a/answer/172179


 
 
 
* {
font-family:Roboto, "Helvetica Neue", Helvetica, Arial, sans-serif;
}
 
 
 
  
  
  
  
 
  
   
Message blocked
   
  
Your message to   noreply@github.com   has been blocked. See technical details below for more information.
  
  
 LEARN MORE 
  
  
  
  
  
 
 
The response from the recipient enterprise administrator was: 
 
The user or domain that you are sending to (or from) has a policy that prohibited the mail that you sent. Please contact your domain administrator for further details. For more information, go to https://support.google.com/a/answer/172179', NULL, NULL, 'mailer-daemon@googlemail.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 09:16:12.834964', '2026-06-18 09:16:12.834964', '2026-06-18 09:16:16.031725');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('2b0ce5c4-110b-4dc6-b564-e7b406ea3de5', 'EMAIL', 'mailer-daemon@googlemail.com', 'Delivery Status Notification (Failure)', '** Message blocked **

Your message to noreply@github.com has been blocked. See technical details below for more information.

Learn more here: https://support.google.com/a/answer/172179

The response from the recipient enterprise administrator was:
The user or domain that you are sending to (or from) has a policy that prohibited the mail that you sent. Please contact your domain administrator for further details. For more information, go to https://support.google.com/a/answer/172179


 
 
 
* {
font-family:Roboto, "Helvetica Neue", Helvetica, Arial, sans-serif;
}
 
 
 
  
  
  
  
 
  
   
Message blocked
   
  
Your message to   noreply@github.com   has been blocked. See technical details below for more information.
  
  
 LEARN MORE 
  
  
  
  
  
 
 
The response from the recipient enterprise administrator was: 
 
The user or domain that you are sending to (or from) has a policy that prohibited the mail that you sent. Please contact your domain administrator for further details. For more information, go to https://support.google.com/a/answer/172179', NULL, NULL, 'mailer-daemon@googlemail.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 09:16:14.917478', '2026-06-18 09:16:14.917478', '2026-06-18 09:16:20.793068');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('c153e9ef-6519-49f1-b1ff-a71a2d795ff4', 'EMAIL', 'raghvendracr1999@gmail.com', 'Credit Card Issue', 'Dear Sir/Madam,
I am writing to raise a complaint regarding charges that have been deducted
from my credit card account. I believe these charges have been applied
unfairly and without adequate explanation.
I request you to review the matter and provide clarification regarding the
reason for the deduction. If the charges have been levied incorrectly,
kindly reverse the amount at the earliest.
I would appreciate a prompt resolution to this issue and a written response
regarding the action taken.
Thank you for your attention to this matter.
Yours faithfully,
Raghu H

 Dear Sir/Madam, I am writing to raise a complaint regarding charges that have been deducted from my credit card account. I believe these charges have been applied unfairly and without adequate explanation.  I request you to review the matter and provide clarification regarding the reason for the deduction. If the charges have been levied incorrectly, kindly reverse the amount at the earliest.  I would appreciate a prompt resolution to this issue and a written response regarding the action taken.  Thank you for your attention to this matter.  Yours faithfully,  Raghu H', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'AGENT_REVIEW_IN_PROGRESS', 'PROCESSING', '2026-06-19 12:18:41', '2026-06-19 12:18:54.183411', '2026-06-19 12:19:11.827635');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('13395800-e2d9-4b8e-92fb-2732912c39c0', 'EMAIL', 'sudarshanchowdaryt@gmail.com', 'Complaint regarding bank account debit', 'Hi,

My name is Sudarshan.

My account is with HDFC, Account number is 72347343444, and amount debited
is 400. The complaint number registered with bank is 7345433.

-- 
Thanks and Regards
---------------------------------------
Sudarshan T

  Hi,     My name is Sudarshan.     My account is with HDFC, Account number is 72347343444, and amount debited is 400. The complaint number registered with bank is 7345433.     --                Thanks and Regards        ---------------------------------------      Sudarshan T', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'AGENT_REVIEW_IN_PROGRESS', 'PROCESSING', '2026-06-19 12:27:58', '2026-06-19 12:28:29.154511', '2026-06-19 12:28:29.170901');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('158ce556-54d1-45a6-a406-816344171c16', 'EMAIL', 'sudarshanchowdaryt@gmail.com', 'Amount debited from account', 'Hi,

My name is Sudarshan. Mobile Number 8904838108

My account is with HDFC, Account number is 72347343444, and amount debited
is 400. The complaint number registered with bank is 7345433.

-- 
Thanks and Regards
---------------------------------------
Sudarshan T

   Hi,     My name is Sudarshan. Mobile Number 8904838108     My account is with HDFC, Account number is 72347343444, and amount debited is 400. The complaint number registered with bank is 7345433.      --                Thanks and Regards        ---------------------------------------      Sudarshan T', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'AGENT_REVIEW_IN_PROGRESS', 'PROCESSING', '2026-06-19 12:32:42', '2026-06-19 12:33:47.001583', '2026-06-19 12:33:47.041566');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('0e2eb385-3f43-42f0-81c6-03955a137f27', 'EMAIL', 'raghvendracr1999@gmail.com', 'Complaint Regarding Failed UPI Transaction and Unsatisfactory Resolution', 'Dear Sir/Madam,
I would like to lodge a complaint regarding a UPI transaction issue that
has not been resolved by my bank.
Details of the Complaint:
Bank Name: [Your Bank Name]
Account Holder Name: [Your Name]
Mobile Number: [Your Mobile Number]
UPI ID: [Your UPI ID]
Transaction Date: [DD/MM/YYYY]
Transaction Amount: ₹[Amount]
Transaction ID (UTR): [Transaction ID]
On [Date], I made a UPI payment of ₹[Amount] through my bank account. The
amount was debited from my account, but the beneficiary did not receive the
payment. Despite waiting for the prescribed settlement period and
contacting the bank''s customer support multiple times, the issue remains
unresolved.
I have already raised a complaint with the bank on [Date], bearing
Complaint Reference Number [Reference Number], but I have not received a
satisfactory resolution.
I kindly request RBI to look into this matter and direct the concerned bank
to investigate the issue and refund the debited amount or ensure the
transaction is completed successfully.
I have attached the transaction details and relevant screenshots for
reference.
Thank you for your assistance.
Yours faithfully,

Raghavendra
Abc
7018176339
Test@g.in

 Dear Sir/Madam, I would like to lodge a complaint regarding a UPI transaction issue that has not been resolved by my bank.  Details of the Complaint:  Bank Name: [Your Bank Name]  Account Holder Name: [Your Name]  Mobile Number: [Your Mobile Number]  UPI ID: [Your UPI ID]  Transaction Date: [DD/MM/YYYY]  Transaction Amount: ₹[Amount]  Transaction ID (UTR): [Transaction ID]  On [Date], I made a UPI payment of ₹[Amount] through my bank account. The amount was debited from my account, but the beneficiary did not receive the payment. Despite waiting for the prescribed settlement period and contacting the bank&#39;s customer support multiple times, the issue remains unresolved.  I have already raised a complaint with the bank on [Date], bearing Complaint Reference Number [Reference Number], but I have not received a satisfactory resolution.  I kindly request RBI to look into this matter and direct the concerned bank to investigate the issue and refund the debited amount or ensure the transaction is completed successfully.  I have attached the transaction details and relevant screenshots for reference.  Thank you for your assistance.  Yours faithfully,     Raghavendra   Abc  7018176339   Test@g.in', NULL, NULL, 'raghvendracr1999@gmail.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 12:18:49.095702', '2026-06-18 12:18:49.095702', '2026-06-18 12:19:00.516831');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('a9b84837-1e7d-4528-904d-2c08a4c9e05d', 'EMAIL', 'shivakumara.s2427@gmail.com', 'HDFC Compliant', 'Dear Support Team,

I would like to register a complaint regarding a failed UPI transaction.

Customer Name: Ramesh Kumar

Mobile Number: 9876543210

Email Address: ramesh.kumar@example.com

Bank Name: ABC Bank

Complaint Category: UPI

Transaction Reference Number (UTR): UPI20260618000123

Transaction Date: 18-June-2026

Transaction Amount: ₹5,000

Issue Description:

On 18-June-2026 at approximately 10:15 AM, I initiated a UPI transfer of
₹5,000 using my savings account. The amount was successfully debited from
my account, but the beneficiary has not received the funds.

The transaction status is currently showing as pending/failed and the
amount has neither been credited to the beneficiary nor refunded to my
account.

I request the bank to investigate this issue and provide a resolution at
the earliest.

Regards,

Ramesh Kumar

Mobile: 9876543210

Email: ramesh.kumar@example.com

  Dear Support Team,  I would like to register a complaint regarding a failed UPI transaction.  Customer Name: Ramesh Kumar  Mobile Number: 9876543210  Email Address:  ramesh.kumar@example.com   Bank Name: ABC Bank  Complaint Category: UPI  Transaction Reference Number (UTR): UPI20260618000123  Transaction Date: 18-June-2026  Transaction Amount: ₹5,000  Issue Description:  On 18-June-2026 at approximately 10:15 AM, I initiated a UPI transfer of ₹5,000 using my savings account. The amount was successfully debited from my account, but the beneficiary has not received the funds.  The transaction status is currently showing as pending/failed and the amount has neither been credited to the beneficiary nor refunded to my account.  I request the bank to investigate this issue and provide a resolution at the earliest.  Regards,  Ramesh Kumar  Mobile: 9876543210  Email:  ramesh.kumar@example.com', NULL, NULL, 'shivakumara.s2427@gmail.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 15:00:06.160489', '2026-06-18 15:00:06.160489', '2026-06-18 15:00:20.683607');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('06d2440b-f5e6-4686-80a2-e00fabad9106', 'EMAIL', 'shivakumara.s2427@gmail.com', 'AXIS Compliant', 'Dear Support Team,

I would like to register a complaint regarding a failed UPI transaction.

Customer Name: Ramesh Kumar

Mobile Number: 9876543210

Email Address: ramesh.kumar@example.com

Bank Name: ABC Bank

Complaint Category: UPI

Transaction Reference Number (UTR): UPI20260618000123

Transaction Date: 18-June-2026

Transaction Amount: ₹5,000

Issue Description:

On 18-June-2026 at approximately 10:15 AM, I initiated a UPI transfer of
₹5,000 using my savings account. The amount was successfully debited from
my account, but the beneficiary has not received the funds.

The transaction status is currently showing as pending/failed and the
amount has neither been credited to the beneficiary nor refunded to my
account.

I request the bank to investigate this issue and provide a resolution at
the earliest.

Regards,

Ramesh Kumar

Mobile: 9876543210

Email: ramesh.kumar@example.com

  Dear Support Team,  I would like to register a complaint regarding a failed UPI transaction.  Customer Name: Ramesh Kumar  Mobile Number: 9876543210  Email Address:  ramesh.kumar@example.com   Bank Name: ABC Bank  Complaint Category: UPI  Transaction Reference Number (UTR): UPI20260618000123  Transaction Date: 18-June-2026  Transaction Amount: ₹5,000  Issue Description:  On 18-June-2026 at approximately 10:15 AM, I initiated a UPI transfer of ₹5,000 using my savings account. The amount was successfully debited from my account, but the beneficiary has not received the funds.  The transaction status is currently showing as pending/failed and the amount has neither been credited to the beneficiary nor refunded to my account.  I request the bank to investigate this issue and provide a resolution at the earliest.  Regards,  Ramesh Kumar  Mobile: 9876543210  Email:  ramesh.kumar@example.com', NULL, NULL, 'shivakumara.s2427@gmail.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Unable to analyze email using Gemini: Gemini API error 404: {
  "error": {
    "code": 404,
    "message": "models/gemini-1.5-flash is not found for API version v1beta, or is not supported for generateContent. Call ModelService.ListModels to see the list of available models and their supported methods.",
    "status": "NOT_FOUND"
  }
}
', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 15:08:51.766354', '2026-06-18 15:08:51.766354', '2026-06-18 15:09:03.278838');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('be0233b7-2097-4698-89d6-3d70f93947e8', 'EMAIL', 'raghvendracr1999@gmail.com', 'Re: Complaint Regarding Failed UPI Transaction and Unsatisfactory Resolution', 'Please remainder mail

On Thu, 18 Jun, 2026, 12:18 pm RaghvendraCR, <raghvendracr1999@gmail.com>
wrote:

> Dear Sir/Madam,
> I would like to lodge a complaint regarding a UPI transaction issue that
> has not been resolved by my bank.
> Details of the Complaint:
> Bank Name: [Your Bank Name]
> Account Holder Name: [Your Name]
> Mobile Number: [Your Mobile Number]
> UPI ID: [Your UPI ID]
> Transaction Date: [DD/MM/YYYY]
> Transaction Amount: ₹[Amount]
> Transaction ID (UTR): [Transaction ID]
> On [Date], I made a UPI payment of ₹[Amount] through my bank account. The
> amount was debited from my account, but the beneficiary did not receive the
> payment. Despite waiting for the prescribed settlement period and
> contacting the bank''s customer support multiple times, the issue remains
> unresolved.
> I have already raised a complaint with the bank on [Date], bearing
> Complaint Reference Number [Reference Number], but I have not received a
> satisfactory resolution.
> I kindly request RBI to look into this matter and direct the concerned
> bank to investigate the issue and refund the debited amount or ensure the
> transaction is completed successfully.
> I have attached the transaction details and relevant screenshots for
> reference.
> Thank you for your assistance.
> Yours faithfully,
>
> Raghavendra
> Abc
> 7018176339
> Test@g.in
>
>

 Please remainder mail     On Thu, 18 Jun, 2026, 12:18 pm RaghvendraCR, &lt; raghvendracr1999@gmail.com &gt; wrote:    Dear Sir/Madam, I would like to lodge a complaint regarding a UPI transaction issue that has not been resolved by my bank.  Details of the Complaint:  Bank Name: [Your Bank Name]  Account Holder Name: [Your Name]  Mobile Number: [Your Mobile Number]  UPI ID: [Your UPI ID]  Transaction Date: [DD/MM/YYYY]  Transaction Amount: ₹[Amount]  Transaction ID (UTR): [Transaction ID]  On [Date], I made a UPI payment of ₹[Amount] through my bank account. The amount was debited from my account, but the beneficiary did not receive the payment. Despite waiting for the prescribed settlement period and contacting the bank&#39;s customer support multiple times, the issue remains unresolved.  I have already raised a complaint with the bank on [Date], bearing Complaint Reference Number [Reference Number], but I have not received a satisfactory resolution.  I kindly request RBI to look into this matter and direct the concerned bank to investigate the issue and refund the debited amount or ensure the transaction is completed successfully.  I have attached the transaction details and relevant screenshots for reference.  Thank you for your assistance.  Yours faithfully,     Raghavendra   Abc  7018176339   Test@g.in', NULL, NULL, 'raghvendracr1999@gmail.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Gemini API key is missing. Configure GEMINI_API_KEY.', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 15:16:56.695385', '2026-06-18 15:16:56.695385', '2026-06-18 15:17:19.048374');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('8f5bcf1d-522a-41ab-9b42-1cbd539ed374', 'EMAIL', 'shivakumara.somashekara@gmail.com', 'Fwd: Upi amount debited but teansaction failed', 'Dear Support Team,


I would like to raise a complaint regarding a failed UPI transaction.


On 18-June-2026 at approximately 10:15 AM, I attempted to transfer ₹5,000
through UPI. The amount was debited from my account, but the beneficiary
did not receive the funds.


Customer Name: Ramesh Kumar


Mobile Number: 9876543210


Email Address: ramesh.kumar@example.com


Bank Name: ABC Bank


UPI ID: ramesh@upi


Transaction Reference Number (UTR): UPI20260618000123


Transaction Date: 18-June-2026


Transaction Amount: ₹5,000


Issue Description:
The transaction status is showing as failed/pending. The amount has been
debited from my account but has not been credited to the beneficiary or
refunded.


I request you to investigate this issue and provide a resolution at the
earliest.


Regards,


Ramesh Kumar


Mobile: 9876543210


Email: ramesh.kumar@example.com

       

 Dear Support Team, 
   
 I would like to raise a complaint regarding a failed UPI transaction. 
   
 On 18-June-2026 at approximately 10:15 AM, I attempted to transfer ₹5,000 through UPI. The amount was debited from my account, but the beneficiary did not receive the funds. 
   
 Customer Name: Ramesh Kumar 
   
 Mobile Number: 9876543210 
   
 Email Address:  ramesh.kumar@example.com  
   
 Bank Name: ABC Bank 
   
 UPI ID: ramesh@upi 
   
 Transaction Reference Number (UTR): UPI20260618000123 
   
 Transaction Date: 18-June-2026 
   
 Transaction Amount: ₹5,000 
   
 Issue Description: 
The transaction status is showing as failed/pending. The amount has been debited from my account but has not been credited to the beneficiary or refunded. 
   
 I request you to investigate this issue and provide a resolution at the earliest. 
   
 Regards, 
   
 Ramesh Kumar 
   
 Mobile: 9876543210 
   
 Email:  ramesh.kumar@example.com', NULL, NULL, 'shivakumara.somashekara@gmail.com', NULL, 'BANK', NULL, NULL, NULL, NULL, NULL, 'INSUFFICIENT_INFORMATION', 0.50, '["manualReviewRequired"]', 'Unable to analyze email using Gemini: Gemini API error 429: {
  "error": {
    "code": 429,
    "message": "You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://ai.google.dev/gemini-api/docs/rate-limits. To monitor your current usage, head to: https://ai.dev/rate-limit. \n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_requests, limit: 0, model: gemini-2.0-flash\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_requests, limit: 0, model: gemini-2.0-flash\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 0, model: gemini-2.0-flash\nPlease retry in 44.534098851s.",
    "status": "RESOURCE_EXHAUSTED",
    "details": [
      {
        "@type": "type.googleapis.com/google.rpc.Help",
        "links": [
          {
            "description": "Learn more about Gemini API quotas",
            "url": "https://ai.google.dev/gemini-api/docs/rate-limits"
          }
        ]
      },
      {
        "@type": "type.googleapis.com/google.rpc.QuotaFailure",
        "violations": [
          {
            "quotaMetric": "generativelanguage.googleapis.com/generate_content_free_tier_requests",
            "quotaId": "GenerateRequestsPerDayPerProjectPerModel-FreeTier",
            "quotaDimensions": {
              "location": "global",
              "model": "gemini-2.0-flash"
            }
          },
          {
            "quotaMetric": "generativelanguage.googleapis.com/generate_content_free_tier_requests",
            "quotaId": "GenerateRequestsPerMinutePerProjectPerModel-FreeTier",
            "quotaDimensions": {
              "model": "gemini-2.0-flash",
              "location": "global"
            }
          },
          {
            "quotaMetric": "generativelanguage.googleapis.com/generate_content_free_tier_input_token_count",
            "quotaId": "GenerateContentInputTokensPerModelPerMinute-FreeTier",
            "quotaDimensions": {
              "model": "gemini-2.0-flash",
              "location": "global"
            }
          }
        ]
      },
      {
        "@type": "type.googleapis.com/google.rpc.RetryInfo",
        "retryDelay": "44s"
      }
    ]
  }
}
', '{}', 'WAITING_FOR_CUSTOMER_RESPONSE', 'COMPLETED', '2026-06-18 15:22:57.842895', '2026-06-18 15:22:57.842895', '2026-06-18 15:23:15.517996');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('86324858-4543-4294-9c12-450ad67ec2f5', 'EMAIL', 'shivakumara.s2427@gmail.com', 'UPI Transaction Failed - Amount Debited but Not Credited', 'Dear Support Team,

I would like to register a complaint regarding a failed UPI transaction.

Customer Name: Ramesh Kumar

Mobile Number: 9876543210

Email Address: ramesh.kumar@example.com

Bank Name: ABC Bank

Complaint Category: UPI

Transaction Reference Number (UTR): UPI20260618000123

Transaction Date: 18-June-2026

Transaction Amount: ₹5,000

Issue Description:

On 18-June-2026 at approximately 10:15 AM, I initiated a UPI transfer of
₹5,000. The amount was successfully debited from my account, but the
beneficiary has not received the funds.

The transaction status is currently showing as pending/failed and the
amount has neither been credited to the beneficiary nor refunded to my
account.

I request the bank to investigate this issue and provide a resolution at
the earliest.

Regards,

Ramesh Kumar

Mobile: 9876543210

Email: ramesh.kumar@example.com

  Dear Support Team,  I would like to register a complaint regarding a failed UPI transaction.  Customer Name: Ramesh Kumar  Mobile Number: 9876543210  Email Address:  ramesh.kumar@example.com   Bank Name: ABC Bank  Complaint Category: UPI  Transaction Reference Number (UTR): UPI20260618000123  Transaction Date: 18-June-2026  Transaction Amount: ₹5,000  Issue Description:  On 18-June-2026 at approximately 10:15 AM, I initiated a UPI transfer of ₹5,000. The amount was successfully debited from my account, but the beneficiary has not received the funds.  The transaction status is currently showing as pending/failed and the amount has neither been credited to the beneficiary nor refunded to my account.  I request the bank to investigate this issue and provide a resolution at the earliest.  Regards,  Ramesh Kumar  Mobile: 9876543210  Email:  ramesh.kumar@example.com', 'Ramesh Kumar', '9876543210', 'ramesh.kumar@example.com', 'ABC Bank', 'BANK', 'UPI', 'UPI Transaction Failed - Amount Debited but Not Credited', 'On 18-June-2026 at approximately 10:15 AM, the customer initiated a UPI transfer of ₹5,000. The amount was successfully debited from the customer''s account, but the beneficiary has not received the funds. The transaction status is showing as pending/failed and the amount has neither been credited to the beneficiary nor refunded.', 'UPI20260618000123', NULL, 'VALID_COMPLAINT', 0.00, '[]', NULL, '{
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
}', 'COMPLAINT_CREATED', 'COMPLETED', '2026-06-19 07:52:08', '2026-06-19 07:53:14.653057', '2026-06-19 07:53:30.874254');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('9152619b-8e11-4acb-8075-e2226040e2ff', 'EMAIL', 'mailer-daemon@googlemail.com', 'Delivery Status Notification (Failure)', '** Address not found **

Your message wasn''t delivered to ramesh.kumar@example.com because the domain example.com couldn''t be found. Check for typos or unnecessary spaces and try again.

Learn more here: https://www.rfc-editor.org/info/rfc7505
(Warning: This link will take you to a third-party site)

The response was:

DNS Error: DNS type ''mx'' lookup of example.com responded with code NOERROR
The domain example.com doesn''t receive email according to the administrator: returned Null MX. For more information, go to https://www.rfc-editor.org/info/rfc7505


 
 
 
* {
font-family:Roboto, "Helvetica Neue", Helvetica, Arial, sans-serif;
}
 
 
 
  
  
  
  
 
  
   
Address not found
   
  
Your message wasn''t delivered to   ramesh.kumar@example.com   because the domain example.com couldn''t be found. Check for typos or unnecessary spaces and try again.
  
  
 LEARN MORE 
  
  
 
This link will take you to a third-party site
  
  
  
  
  
 
 
The response was: 
 
DNS Error: DNS type ''mx'' lookup of example.com responded with code NOERROR
The domain example.com doesn''t receive email according to the administrator: returned Null MX. For more information, go to https://www.rfc-editor.org/info/rfc7505', '', '', 'ramesh.kumar@example.com', '', 'BANK', 'OTHER', '', 'The email delivery status notification indicates a failure to deliver a message to the recipient due to a domain resolution error (example.com).', '', NULL, 'REJECTED', 0.00, '["customerName","customerMobile","entityName"]', 'This is an automated delivery notification (mailer-daemon) regarding email delivery failure, not a banking complaint.', '{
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
}', 'REJECTED', 'COMPLETED', '2026-06-19 07:53:35', '2026-06-19 07:54:20.135663', '2026-06-19 07:54:37.084916');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('d797862f-c215-47e9-9398-e62c5028806c', 'EMAIL', 'raghvendracr1999@gmail.com', 'Re: Complaint Regarding Failed UPI Transaction and Unsatisfactory Resolution', 'Hiii track My complaint

On Thu, 18 Jun, 2026, 3:16 pm RaghvendraCR, <raghvendracr1999@gmail.com>
wrote:

> Please remainder mail
>
> On Thu, 18 Jun, 2026, 12:18 pm RaghvendraCR, <raghvendracr1999@gmail.com>
> wrote:
>
>> Dear Sir/Madam,
>> I would like to lodge a complaint regarding a UPI transaction issue that
>> has not been resolved by my bank.
>> Details of the Complaint:
>> Bank Name: [Your Bank Name]
>> Account Holder Name: [Your Name]
>> Mobile Number: [Your Mobile Number]
>> UPI ID: [Your UPI ID]
>> Transaction Date: [DD/MM/YYYY]
>> Transaction Amount: ₹[Amount]
>> Transaction ID (UTR): [Transaction ID]
>> On [Date], I made a UPI payment of ₹[Amount] through my bank account. The
>> amount was debited from my account, but the beneficiary did not receive the
>> payment. Despite waiting for the prescribed settlement period and
>> contacting the bank''s customer support multiple times, the issue remains
>> unresolved.
>> I have already raised a complaint with the bank on [Date], bearing
>> Complaint Reference Number [Reference Number], but I have not received a
>> satisfactory resolution.
>> I kindly request RBI to look into this matter and direct the concerned
>> bank to investigate the issue and refund the debited amount or ensure the
>> transaction is completed successfully.
>> I have attached the transaction details and relevant screenshots for
>> reference.
>> Thank you for your assistance.
>> Yours faithfully,
>>
>> Raghavendra
>> Abc
>> 7018176339
>> Test@g.in
>>
>>

 Hiii track My complaint     On Thu, 18 Jun, 2026, 3:16 pm RaghvendraCR, &lt; raghvendracr1999@gmail.com &gt; wrote:    Please remainder mail     On Thu, 18 Jun, 2026, 12:18 pm RaghvendraCR, &lt; raghvendracr1999@gmail.com &gt; wrote:    Dear Sir/Madam, I would like to lodge a complaint regarding a UPI transaction issue that has not been resolved by my bank.  Details of the Complaint:  Bank Name: [Your Bank Name]  Account Holder Name: [Your Name]  Mobile Number: [Your Mobile Number]  UPI ID: [Your UPI ID]  Transaction Date: [DD/MM/YYYY]  Transaction Amount: ₹[Amount]  Transaction ID (UTR): [Transaction ID]  On [Date], I made a UPI payment of ₹[Amount] through my bank account. The amount was debited from my account, but the beneficiary did not receive the payment. Despite waiting for the prescribed settlement period and contacting the bank&#39;s customer support multiple times, the issue remains unresolved.  I have already raised a complaint with the bank on [Date], bearing Complaint Reference Number [Reference Number], but I have not received a satisfactory resolution.  I kindly request RBI to look into this matter and direct the concerned bank to investigate the issue and refund the debited amount or ensure the transaction is completed successfully.  I have attached the transaction details and relevant screenshots for reference.  Thank you for your assistance.  Yours faithfully,     Raghavendra   Abc  7018176339   Test@g.in', 'Raghavendra', '7018176339', 'raghvendracr1999@gmail.com', '', 'BANK', 'UPI', 'Complaint Regarding Failed UPI Transaction and Unsatisfactory Resolution', 'Customer reported a failed UPI transaction where the amount was debited but the beneficiary did not receive the payment. The issue remains unresolved despite multiple follow-ups and an existing complaint reference number.', '', NULL, 'INSUFFICIENT_INFORMATION', 0.80, '["entityName"]', NULL, '{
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
}', 'INSUFFICIENT_INFORMATION', 'WAITING_FOR_CUSTOMER_INPUT', '2026-06-19 11:51:55', '2026-06-19 11:53:56.349249', '2026-06-19 11:54:20.334981');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('3a97008a-03be-43de-89e6-7d103ac94235', 'EMAIL', 'mailer-daemon@googlemail.com', 'Delivery Status Notification (Failure)', '** Address not found **

Your message wasn''t delivered to ramesh.kumar@example.com because the domain example.com couldn''t be found. Check for typos or unnecessary spaces and try again.

Learn more here: https://www.rfc-editor.org/info/rfc7505
(Warning: This link will take you to a third-party site)

The response was:

DNS Error: DNS type ''mx'' lookup of example.com responded with code NOERROR
The domain example.com doesn''t receive email according to the administrator: returned Null MX. For more information, go to https://www.rfc-editor.org/info/rfc7505


 
 
 
* {
font-family:Roboto, "Helvetica Neue", Helvetica, Arial, sans-serif;
}
 
 
 
  
  
  
  
 
  
   
Address not found
   
  
Your message wasn''t delivered to   ramesh.kumar@example.com   because the domain example.com couldn''t be found. Check for typos or unnecessary spaces and try again.
  
  
 LEARN MORE 
  
  
 
This link will take you to a third-party site
  
  
  
  
  
 
 
The response was: 
 
DNS Error: DNS type ''mx'' lookup of example.com responded with code NOERROR
The domain example.com doesn''t receive email according to the administrator: returned Null MX. For more information, go to https://www.rfc-editor.org/info/rfc7505', 'ramesh.kumar', '', 'ramesh.kumar@example.com', 'googlemail.com', 'BANK', 'OTHER', 'Delivery Status Notification (Failure)', 'Delivery of message to ramesh.kumar@example.com failed due to domain example.com not being found or having a Null MX record.', '', NULL, 'REJECTED', 0.00, '[]', 'Non-complaint technical email (Delivery Status Notification).', '{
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
}', 'REJECTED', 'COMPLETED', '2026-06-19 07:54:41', '2026-06-19 07:55:26.222831', '2026-06-19 07:55:42.751751');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('213c2b54-0333-4692-9302-a62ebd565d21', 'EMAIL', 'mailer-daemon@googlemail.com', 'Delivery Status Notification (Failure)', '** Address not found **

Your message wasn''t delivered to ramesh.kumar@example.com because the domain example.com couldn''t be found. Check for typos or unnecessary spaces and try again.

Learn more here: https://www.rfc-editor.org/info/rfc7505
(Warning: This link will take you to a third-party site)

The response was:

DNS Error: DNS type ''mx'' lookup of example.com responded with code NOERROR
The domain example.com doesn''t receive email according to the administrator: returned Null MX. For more information, go to https://www.rfc-editor.org/info/rfc7505


 
 
 
* {
font-family:Roboto, "Helvetica Neue", Helvetica, Arial, sans-serif;
}
 
 
 
  
  
  
  
 
  
   
Address not found
   
  
Your message wasn''t delivered to   ramesh.kumar@example.com   because the domain example.com couldn''t be found. Check for typos or unnecessary spaces and try again.
  
  
 LEARN MORE 
  
  
 
This link will take you to a third-party site
  
  
  
  
  
 
 
The response was: 
 
DNS Error: DNS type ''mx'' lookup of example.com responded with code NOERROR
The domain example.com doesn''t receive email according to the administrator: returned Null MX. For more information, go to https://www.rfc-editor.org/info/rfc7505', '', '', '', '', 'BANK', 'OTHER', '', 'Email delivery failure notification indicating the domain example.com could not be found.', '', NULL, 'REJECTED', 0.00, '["customerName","customerMobile","customerEmail","entityName"]', 'Non-complaint email: Delivery status notification failure.', '{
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
}', 'REJECTED', 'COMPLETED', '2026-06-19 07:55:46', '2026-06-19 07:56:31.864633', '2026-06-19 07:56:47.482582');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('9674d0cf-5f33-4c48-9733-1f1825704917', 'EMAIL', 'shivakumara.s2427@gmail.com', 'UPI Transaction Failed - Amount Debited but Not Credited', 'Dear Support Team,

I would like to register a complaint regarding a failed UPI transaction.

Customer Name: Ramesh Kumar

Mobile Number: 9812345678

Email Address: s <ramesh.kumar@example.com>hivakumara.somashekara@gmail.com

Bank Name: ABC Bank

Complaint Category: UPI

Transaction Reference Number (UTR): UPI20260618000123

Transaction Date: 18-June-2026

Transaction Amount: ₹5,000

Issue Description:

On 18-June-2026 at approximately 10:15 AM, I initiated a UPI transfer of
₹5,000 using my savings account. The amount was successfully debited from
my account, but the beneficiary has not received the funds.

The transaction status is currently showing as pending/failed and the
amount has neither been credited to the beneficiary nor refunded to my
account.

I request the bank to investigate this issue and provide a resolution at
the earliest.

Regards,

Ramesh Kumar

Mobile: 9812345678

Email: Dear Support Team,

I would like to register a complaint regarding a failed UPI transaction.

Customer Name: Ramesh Kumar

Mobile Number: 9812345678

Email Address: s <ramesh.kumar@example.com>hivakumara.somashekara@gmail.com

Bank Name: ABC Bank

Complaint Category: UPI

Transaction Reference Number (UTR): UPI20260618000123

Transaction Date: 18-June-2026

Transaction Amount: ₹5,000

Issue Description:

On 18-June-2026 at approximately 10:15 AM, I initiated a UPI transfer of
₹5,000 using my savings account. The amount was successfully debited from
my account, but the beneficiary has not received the funds.

The transaction status is currently showing as pending/failed and the
amount has neither been credited to the beneficiary nor refunded to my
account.

I request the bank to investigate this issue and provide a resolution at
the earliest.

Regards,

Ramesh Kumar

Mobile: 9812345678

Email: shivakumara.somashekara@gmail.com

  Dear Support Team,  I would like to register a complaint regarding a failed UPI transaction.  Customer Name: Ramesh Kumar  Mobile Number: 9812345678  Email Address:  s  hivakumara.somashekara@gmail.com   Bank Name: ABC Bank  Complaint Category: UPI  Transaction Reference Number (UTR): UPI20260618000123  Transaction Date: 18-June-2026  Transaction Amount: ₹5,000  Issue Description:  On 18-June-2026 at approximately 10:15 AM, I initiated a UPI transfer of ₹5,000 using my savings account. The amount was successfully debited from my account, but the beneficiary has not received the funds.  The transaction status is currently showing as pending/failed and the amount has neither been credited to the beneficiary nor refunded to my account.  I request the bank to investigate this issue and provide a resolution at the earliest.  Regards,  Ramesh Kumar  Mobile:  9812345678   Email:  Dear Support Team,   I would like to register a complaint regarding a failed UPI transaction.  Customer Name: Ramesh Kumar  Mobile Number:  9812345678   Email Address:  s   hivakumara.somashekara@gmail.com    Bank Name: ABC Bank  Complaint Category: UPI  Transaction Reference Number (UTR): UPI20260618000123  Transaction Date: 18-June-2026  Transaction Amount: ₹5,000  Issue Description:  On 18-June-2026 at approximately 10:15 AM, I initiated a UPI transfer of ₹5,000 using my savings account. The amount was successfully debited from my account, but the beneficiary has not received the funds.  The transaction status is currently showing as pending/failed and the amount has neither been credited to the beneficiary nor refunded to my account.  I request the bank to investigate this issue and provide a resolution at the earliest.  Regards,  Ramesh Kumar  Mobile:  9812345678   Email: s  hivakumara.somashekara@gmail.com', 'Ramesh Kumar', '9812345678', 'shivakumara.somashekara@gmail.com', 'ABC Bank', 'BANK', 'UPI', 'UPI Transaction Failed - Amount Debited but Not Credited', 'Customer attempted a UPI transfer of ₹5,000 on 18-June-2026 at 10:15 AM. The amount was debited from the account, but the beneficiary did not receive the funds and the amount has not been refunded.', 'UPI20260618000123', '2026-06-18', 'VALID_COMPLAINT', 1.00, '[]', NULL, '{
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
}', 'COMPLAINT_CREATED', 'COMPLETED', '2026-06-19 07:57:38', '2026-06-19 07:58:40.858781', '2026-06-19 07:58:52.877188');
INSERT INTO public.request (request_id, source_type, sender_email, raw_subject, raw_body, customer_name, customer_mobile, customer_email, entity_name, entity_type, complaint_category, complaint_subject, complaint_description, reference_number, incident_date, request_decision, confidence_score, missing_fields, rejection_reason, raw_llm_response, request_status, agent_status, received_at, created_at, updated_at) VALUES ('dab0c87b-73bf-4e04-82d2-ab1904cf3db6', 'EMAIL', 'security@getgitguardian.com', '[agenticpioneer/backend-service] SMTP credentials exposed on GitHub', '[agenticpioneer/backend-service] SMTP credentials exposed on GitHub 
     
        @media only screen and (max-width: 640px) {
            body {
                padding: 0 !important;
            }
        }
     
 

 
     
         
              
             
                 
                     
                         
                            
                         
                         
                             
                                 
                                     
                                         
                                            GitGuardian has detected the following SMTP credentials exposed within your GitHub account. 
                                         
                                     
                                     
                                         
                                              Details  
                                             - Secret type:  SMTP credentials  
                                             - Repository: agenticpioneer/backend-service 
                                             - Pushed date: June 19th 2026, 07:52:56 UTC 
                                         
                                     
                                     
                                         
                                         Fix this secret leak 
                                         
                                     
                                 
                             
                         
                     
                     
                         
                             
                                 Read our  guide  to remediate an exposed secret. 
                                  GitGuardian  is the code security platform for the DevOps generation, trusted by 300,000 developers worldwide. 
                             
                         
                     
                     
                         
                             
                                 Unsubscribe  from these alerts.
                             
                         
                     
                 
             
         
     

 
  unsubscribe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'AGENT_REVIEW_IN_PROGRESS', 'PROCESSING', '2026-06-19 13:24:14', '2026-06-19 13:25:01.721268', '2026-06-19 13:25:01.877655');


--
-- PostgreSQL database dump complete
--


