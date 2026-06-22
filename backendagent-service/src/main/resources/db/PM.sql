INSERT INTO policy_master
(policy_code, policy_title, complaint_category, department, policy_type, source_name, effective_from, summary, policy_text, keywords, priority_weight)
VALUES

    ('DIGI_UPI_FAILED_DEBIT_NO_CREDIT', 'Failed UPI transaction - amount debited but not credited', 'UPI', 'DIGITAL_PAYMENTS', 'RBI_CIRCULAR', 'RBI TAT and Customer Compensation for Failed Transactions', '2019-09-20',
     'Use for UPI complaints where amount is debited from customer account but beneficiary has not received credit.',
     'Officer should verify UTR, debit confirmation, beneficiary bank status, reversal status and whether auto-reversal was completed within prescribed timeline.',
     'upi, utr, debited, not credited, failed transaction, reversal, beneficiary, phonepe, gpay, paytm', 10),

    ('DIGI_UPI_REVERSAL_DELAY', 'UPI reversal delay or refund not received', 'UPI', 'DIGITAL_PAYMENTS', 'RBI_CIRCULAR', 'RBI TAT and Customer Compensation for Failed Transactions', '2019-09-20',
     'Use when customer says failed UPI amount was not reversed after waiting period.',
     'Officer should check whether failed transaction reversal was processed and whether delay compensation is applicable as per failed transaction rules.',
     'upi refund, reversal delay, auto reversal, compensation, failed upi, debit reversal', 10),

    ('DIGI_UPI_P2M_MERCHANT_FAILURE', 'UPI merchant payment failed but amount debited', 'UPI', 'DIGITAL_PAYMENTS', 'RBI_CIRCULAR', 'RBI Failed Transaction TAT', '2019-09-20',
     'Use for merchant UPI payments where customer was debited but merchant did not receive confirmation.',
     'Officer should verify transaction type, merchant confirmation, acquirer response, switch status and refund/reversal details.',
     'upi merchant, p2m, merchant not received, qr payment, upi failed, refund', 9),

    ('DIGI_UPI_WRONG_STATUS', 'UPI transaction status mismatch', 'UPI', 'DIGITAL_PAYMENTS', 'POLICY_KB', 'Digital Payment Complaint Handling', '2020-08-06',
     'Use when app shows success/failure differently from bank account statement.',
     'Officer should compare app status, bank ledger, NPCI/switch status and beneficiary confirmation.',
     'upi status mismatch, pending, success but not credited, failure, bank statement', 8),

    ('DIGI_IMPS_FAILED', 'IMPS failed transaction', 'OTHER', 'DIGITAL_PAYMENTS', 'RBI_CIRCULAR', 'RBI Failed Transaction TAT', '2019-09-20',
     'Use for IMPS transfer failure where amount was debited or not reversed.',
     'Officer should verify IMPS reference number, remitter bank debit, beneficiary bank response and reversal status.',
     'imps, failed transfer, debit, reversal, beneficiary not credited', 8),

    ('DIGI_NEFT_FAILED', 'NEFT failed or delayed credit', 'OTHER', 'DIGITAL_PAYMENTS', 'RBI_FAQ', 'RBI NEFT FAQ and Customer Service', '2014-01-21',
     'Use for NEFT complaints involving delay, failed credit, or non-reversal.',
     'Officer should verify NEFT UTR, batch status, beneficiary bank response and whether customer was guided to bank grievance channel.',
     'neft, utr, delayed credit, failed neft, beneficiary bank, grievance', 8),

    ('DIGI_RTGS_FAILED', 'RTGS failed or delayed credit', 'OTHER', 'DIGITAL_PAYMENTS', 'RBI_FAQ', 'RBI RTGS FAQ', '2021-11-12',
     'Use for RTGS payment delay, failure, or non-credit complaints.',
     'Officer should check RTGS transaction reference, settlement status and bank grievance redressal details.',
     'rtgs, delayed rtgs, failed rtgs, high value transfer, beneficiary not credited', 8),

    ('DIGI_ODR_DIGITAL_PAYMENT', 'Online Dispute Resolution for digital payments', 'UPI', 'DIGITAL_PAYMENTS', 'RBI_CIRCULAR', 'RBI ODR System for Digital Payments', '2020-08-06',
     'Use when complaint relates to unresolved digital payment dispute requiring digital dispute workflow.',
     'Officer should identify if dispute can be handled through digital payment ODR process and ensure evidence is captured.',
     'odr, online dispute resolution, digital payment, dispute, upi complaint', 7),

    ('DIGI_UNAUTHORIZED_EBANKING', 'Unauthorised electronic banking transaction', 'OTHER', 'DIGITAL_PAYMENTS', 'RBI_CIRCULAR', 'RBI Customer Protection - Unauthorised Electronic Banking Transactions', '2017-07-06',
     'Use for complaints where customer denies authorising internet banking, mobile banking, UPI or electronic transaction.',
     'Officer should check reporting time, customer negligence, bank/system deficiency and liability treatment.',
     'unauthorized transaction, fraud, electronic banking, customer liability, mobile banking, internet banking', 10),

    ('DIGI_CUSTOMER_LIABILITY_REPORTING', 'Customer liability depends on reporting timeline', 'OTHER', 'DIGITAL_PAYMENTS', 'RBI_CIRCULAR', 'RBI Limiting Liability of Customers', '2017-07-06',
     'Use when customer reports fraud or unauthorised transaction and liability needs assessment.',
     'Officer should capture date/time of transaction, date/time of complaint, bank notification, customer response and liability classification.',
     'limited liability, zero liability, fraud reported, reporting delay, unauthorized debit', 10),

    ('DIGI_MOBILE_BANKING_SECURITY', 'Mobile banking transaction security', 'OTHER', 'DIGITAL_PAYMENTS', 'RBI_MASTER_CIRCULAR', 'RBI Mobile Banking Transactions Guidelines', '2015-07-01',
     'Use for complaints related to mobile banking failure, security, OTP, app transaction or mobile transfer.',
     'Officer should verify registered mobile, authentication logs, transaction channel, device/app details and security controls.',
     'mobile banking, otp, app transaction, authentication, mobile transfer, security', 6),

    ('DIGI_CYBER_FRAUD_CONTROL', 'Cyber fraud and digital transaction security controls', 'OTHER', 'DIGITAL_PAYMENTS', 'RBI_CIRCULAR', 'RBI Cyber Security Framework in Banks', '2016-06-02',
     'Use where complaint indicates cyber fraud, suspicious digital activity or bank security control failure.',
     'Officer should check fraud reporting channel, cyber incident indicators, suspicious access and bank fraud-control process.',
     'cyber fraud, digital fraud, phishing, malware, account hacked, suspicious transaction', 6),

    ('CARD_UNAUTHORIZED_TRANSACTION', 'Unauthorised debit or credit card transaction', 'DEBIT_CARD', 'CARD_SERVICES', 'RBI_CARD_DIRECTION', 'RBI Card Transactions FAQ / Card Directions', '2022-04-21',
     'Use when customer denies debit card or credit card transaction.',
     'Officer should verify card-present/card-not-present mode, authentication, OTP/AFA, reporting time and card-block status.',
     'unauthorized card, debit card fraud, credit card fraud, otp, card not used, afa', 10),

    ('CARD_NO_AFA_TRANSACTION', 'Card transaction without additional factor authentication', 'DEBIT_CARD', 'CARD_SERVICES', 'RBI_FAQ', 'RBI Card Transactions FAQ', '2023-05-11',
     'Use when customer says transaction was not authenticated by OTP or AFA.',
     'Officer should verify whether AFA was required, whether transaction was domestic/international and whether issuer reimbursement rules apply.',
     'card transaction without otp, no afa, unauthorized card, reimbursement, issuer bank', 9),

    ('CARD_ATM_CASH_NOT_DISPENSED', 'ATM cash not dispensed but account debited', 'DEBIT_CARD', 'CARD_SERVICES', 'RBI_CIRCULAR', 'RBI Failed Transaction TAT', '2019-09-20',
     'Use for ATM withdrawal where cash was not dispensed but amount was debited.',
     'Officer should verify ATM ID, transaction date/time, switch response, cash reconciliation and reversal status.',
     'atm cash not dispensed, account debited, atm failed, reversal, debit card', 10),

    ('CARD_POS_FAILED_DEBIT', 'POS/card payment failed but amount debited', 'DEBIT_CARD', 'CARD_SERVICES', 'RBI_CIRCULAR', 'RBI Failed Transaction TAT', '2019-09-20',
     'Use for merchant card/POS transaction where customer was debited but merchant did not receive confirmation.',
     'Officer should verify POS terminal, merchant acquirer response, issuer debit and reversal status.',
     'pos failed, card payment failed, amount debited, merchant not received, reversal', 8),

    ('CARD_CREDIT_CARD_BILLING_DISPUTE', 'Credit card billing dispute', 'CREDIT_CARD', 'CARD_SERVICES', 'RBI_CARD_DIRECTION', 'RBI Credit Card and Debit Card Directions', '2022-04-21',
     'Use for disputes around wrong charges, billing error, interest, late fee or payment posting.',
     'Officer should review statement cycle, payment posting, disputed transaction, interest/fee computation and customer communication.',
     'credit card bill, wrong charge, late fee, interest, payment not posted, statement dispute', 9),

    ('CARD_UNSOLICITED_CREDIT_CARD', 'Unsolicited credit card issued without consent', 'CREDIT_CARD', 'CARD_SERVICES', 'RBI_CARD_DIRECTION', 'RBI Credit Card Directions FAQ', '2024-03-07',
     'Use when customer complains a credit card was issued without explicit consent.',
     'Officer should verify application consent, activation status, fees charged and closure/reversal requirement.',
     'unsolicited card, credit card without consent, card issued, activation, charges', 9),

    ('CARD_CREDIT_LIMIT_CHANGE', 'Credit card limit changed without proper consent', 'CREDIT_CARD', 'CARD_SERVICES', 'RBI_CARD_DIRECTION', 'RBI Credit Card and Debit Card Directions', '2022-04-21',
     'Use for credit card limit increase/decrease complaints.',
     'Officer should check consent, communication, limit revision records and whether customer request was honoured.',
     'credit limit, card limit changed, without consent, limit reduction, limit increase', 7),

    ('CARD_REFUND_NOT_CREDITED', 'Credit card refund not credited', 'CREDIT_CARD', 'CARD_SERVICES', 'RBI_CARD_DIRECTION', 'RBI Credit Card Directions', '2022-04-21',
     'Use when merchant refund is not reflected in credit card account.',
     'Officer should check merchant refund reference, card account posting, statement adjustment and payment due impact.',
     'credit card refund, refund not credited, merchant refund, card statement, payment due', 8),

    ('CARD_CLOSURE_DELAY', 'Credit card closure delay', 'CREDIT_CARD', 'CARD_SERVICES', 'RBI_CARD_DIRECTION', 'RBI Credit Card Directions', '2022-04-21',
     'Use when customer requested card closure but bank delayed or continued billing.',
     'Officer should verify closure request date, outstanding dues, card status and billing after closure request.',
     'credit card closure, close card, annual fee after closure, closure delay', 8),

    ('CARD_TOKENISATION_DISPUTE', 'Card tokenisation or saved card dispute', 'CREDIT_CARD', 'CARD_SERVICES', 'RBI_FAQ', 'RBI Card Tokenisation FAQ', '2022-10-01',
     'Use for complaints about card tokenisation, saved cards, or token misuse.',
     'Officer should verify token request, merchant token, card network/issuer role and transaction authentication.',
     'tokenisation, saved card, card token, token misuse, online card payment', 6),

    ('LOAN_PENAL_CHARGES', 'Penal charges in loan account', 'LOAN', 'LOAN_SERVICES', 'RBI_FAQ', 'RBI Fair Lending Practice - Penal Charges', '2024-01-15',
     'Use when borrower complains about penal charges, penal interest or late payment charges.',
     'Officer should check loan agreement disclosure, charge basis, default amount and whether penal charge is capitalised or excessive.',
     'loan penal charges, penal interest, late payment charge, overdue charge, fair lending', 10),

    ('LOAN_FLOATING_RATE_EMI_RESET', 'Floating interest rate EMI reset issue', 'LOAN', 'LOAN_SERVICES', 'RBI_FAQ', 'RBI Reset of Floating Interest Rate on EMI based Personal Loans', '2025-01-10',
     'Use when borrower complains about EMI increase, tenor extension or floating rate reset.',
     'Officer should verify reset clause, customer communication, available options, interest rate change and consent/disclosure.',
     'floating interest, emi reset, tenor increase, home loan emi, personal loan emi, interest rate reset', 10),

    ('LOAN_DIGITAL_LENDING_CHARGES', 'Digital lending charges and transparency', 'LOAN', 'LOAN_SERVICES', 'RBI_FAQ', 'RBI Digital Lending Guidelines', '2023-02-14',
     'Use for complaints about digital loan app charges, hidden fees, penal charges or unclear disclosures.',
     'Officer should check key fact statement, charges disclosure, lending service provider role and borrower consent.',
     'digital lending, loan app, hidden charges, key fact statement, processing fee, penal charges', 9),

    ('LOAN_DLG_DIGITAL_LENDING', 'Default Loss Guarantee in digital lending', 'LOAN', 'LOAN_SERVICES', 'RBI_FAQ', 'RBI DLG Guidelines in Digital Lending', '2024-11-05',
     'Use for digital lending ecosystem issues involving regulated entity and lending service provider.',
     'Officer should verify whether complaint relates to RE, LSP, guarantee arrangement, recovery conduct or borrower disclosure.',
     'dlg, default loss guarantee, digital lending, loan app, regulated entity, lsp', 6),

    ('LOAN_MICROFINANCE_PREPAYMENT', 'Microfinance loan prepayment penalty complaint', 'LOAN', 'LOAN_SERVICES', 'RBI_FAQ', 'RBI Microfinance Loan Framework', '2025-01-30',
     'Use when borrower complains about prepayment penalty on microfinance loan.',
     'Officer should check loan type, microfinance classification, prepayment charges and borrower communication.',
     'microfinance, prepayment penalty, mfi loan, small borrower, loan charges', 8),

    ('LOAN_MICROFINANCE_RECOVERY', 'Microfinance recovery conduct complaint', 'LOAN', 'LOAN_SERVICES', 'RBI_FRAMEWORK', 'RBI Microfinance Loan Framework', '2025-01-30',
     'Use when borrower alleges harassment, unfair recovery or coercive collection practices.',
     'Officer should verify recovery agent details, contact timings, conduct, borrower grievance and entity policy.',
     'microfinance recovery, harassment, collection agent, recovery conduct, borrower complaint', 9),

    ('LOAN_NBFC_EXCESSIVE_INTEREST', 'NBFC excessive interest or charges complaint', 'LOAN', 'LOAN_SERVICES', 'RBI_FAIR_PRACTICE', 'RBI Fair Practices Code for NBFCs', '2015-07-01',
     'Use when customer complains NBFC charged excessive interest, service charges or penal interest.',
     'Officer should verify agreement disclosure, annualised interest, penal charge, borrower communication and fair-practice compliance.',
     'nbfc, excessive interest, high interest, service charges, fair practices code', 8),

    ('LOAN_STATEMENT_NO_DUES', 'Loan statement or no-dues certificate delay', 'LOAN', 'LOAN_SERVICES', 'POLICY_KB', 'Loan Servicing Complaint Handling', '2024-01-01',
     'Use for complaints about non-issue of loan statement, foreclosure statement or no-dues certificate.',
     'Officer should verify loan closure status, outstanding balance, statement request, document dispatch and pending lien/collateral release.',
     'loan statement, no dues certificate, foreclosure statement, closure letter, collateral release', 7),

    ('LOAN_EMI_DEBIT_DISPUTE', 'EMI debited incorrectly or multiple times', 'LOAN', 'LOAN_SERVICES', 'POLICY_KB', 'Loan Account Servicing', '2024-01-01',
     'Use when customer complains EMI was debited twice or after loan closure.',
     'Officer should verify mandate, repayment schedule, debit records, refund status and account adjustment.',
     'emi debited twice, emi after closure, nach, auto debit, loan repayment dispute', 8),

    ('LOAN_CIBIL_CREDIT_REPORT', 'Credit bureau reporting dispute after loan repayment', 'LOAN', 'LOAN_SERVICES', 'POLICY_KB', 'Credit Information Complaint Handling', '2024-01-01',
     'Use when customer says loan repayment or closure is not correctly reported to credit bureau.',
     'Officer should verify repayment status, bureau reporting file, dispute date, correction request and customer communication.',
     'cibil, credit report, loan closed, wrong reporting, credit score, bureau dispute', 7),

    ('ACCOUNT_KYC_UPDATE_DELAY', 'KYC update delay or account restriction', 'SAVINGS_ACCOUNT', 'ACCOUNT_SERVICES', 'RBI_KYC', 'RBI Master Direction on KYC FAQ', '2025-06-09',
     'Use when account is restricted, frozen or transaction blocked due to KYC issue.',
     'Officer should verify KYC status, customer submission, pending documents, risk category and communication sent.',
     'kyc, re-kyc, account frozen, account restricted, document update, kyc pending', 9),

    ('ACCOUNT_UNAUTHORIZED_DEBIT', 'Unauthorised debit from savings account', 'SAVINGS_ACCOUNT', 'ACCOUNT_SERVICES', 'RBI_CIRCULAR', 'RBI Customer Protection - Unauthorised Electronic Banking Transactions', '2017-07-06',
     'Use for savings account debit denied by customer.',
     'Officer should check channel, authentication, reporting time, transaction logs and liability treatment.',
     'unauthorized debit, savings account fraud, account debited, transaction not done, liability', 10),

    ('ACCOUNT_CHARGES_DISPUTE', 'Savings account charges dispute', 'SAVINGS_ACCOUNT', 'ACCOUNT_SERVICES', 'CUSTOMER_SERVICE', 'RBI Customer Service in Banks', '2015-07-01',
     'Use when customer disputes service charges, SMS charges, minimum balance charges or account fees.',
     'Officer should verify schedule of charges, disclosure, account type, fee posting and reversal eligibility.',
     'bank charges, service charge, minimum balance, sms charge, account fee, wrong deduction', 7),

    ('ACCOUNT_STATEMENT_PASSBOOK', 'Account statement or passbook service issue', 'SAVINGS_ACCOUNT', 'ACCOUNT_SERVICES', 'CUSTOMER_SERVICE', 'RBI Customer Service in Banks', '2015-07-01',
     'Use when customer is not receiving statement, passbook update, or transaction details.',
     'Officer should verify statement request, branch/service channel, statement period and delivery mode.',
     'account statement, passbook, transaction details, statement not received, branch service', 5),

    ('ACCOUNT_CLOSURE_DELAY', 'Savings account closure delay', 'SAVINGS_ACCOUNT', 'ACCOUNT_SERVICES', 'CUSTOMER_SERVICE', 'RBI Customer Service in Banks', '2015-07-01',
     'Use for complaint where bank delays closure of savings account.',
     'Officer should verify closure request, pending dues, linked products, debit freeze and closure confirmation.',
     'account closure, close savings account, closure delay, branch complaint', 7),

    ('ACCOUNT_DORMANT_INOPERATIVE', 'Dormant or inoperative account issue', 'SAVINGS_ACCOUNT', 'ACCOUNT_SERVICES', 'CUSTOMER_SERVICE', 'RBI Customer Service in Banks', '2015-07-01',
     'Use for complaints about dormant/inoperative account activation or blocked withdrawal.',
     'Officer should verify account status, KYC, activation request, branch processing and communication.',
     'dormant account, inoperative account, activation, withdrawal blocked, account inactive', 7),

    ('ACCOUNT_UNCLAIMED_DEPOSIT', 'Unclaimed deposit or DEA Fund claim', 'SAVINGS_ACCOUNT', 'ACCOUNT_SERVICES', 'RBI_FAQ', 'RBI DEA Fund Scheme / UDGAM', '2024-03-05',
     'Use when customer/legal heir claims old deposit or unclaimed balance.',
     'Officer should verify depositor details, bank branch, claim documents, DEA/UDGAM status and repayment with applicable interest.',
     'unclaimed deposit, dea fund, udgam, old account, deposit claim, legal heir', 8),

    ('ACCOUNT_CHEQUE_DISPUTE', 'Cheque related service complaint', 'SAVINGS_ACCOUNT', 'ACCOUNT_SERVICES', 'CUSTOMER_SERVICE', 'RBI Customer Service in Banks', '2015-07-01',
     'Use for cheque clearing delay, wrong debit, cheque return or stop-payment issue.',
     'Officer should verify cheque number, clearing status, return reason, stop-payment instruction and bank response.',
     'cheque, clearing delay, cheque return, stop payment, wrong debit', 6),

    ('ACCOUNT_MANDATE_FAILURE', 'NACH/ECS mandate failure or wrong debit', 'SAVINGS_ACCOUNT', 'ACCOUNT_SERVICES', 'POLICY_KB', 'Electronic Mandate Complaint Handling', '2024-01-01',
     'Use when customer complains mandate debit failed, duplicate debit or mandate not cancelled.',
     'Officer should verify mandate reference, debit date, biller/lender instruction, cancellation request and refund status.',
     'nach, ecs, mandate, auto debit, duplicate debit, mandate cancellation', 7),

    ('GENERAL_RBI_IOS_ADMISSIBILITY', 'RB-IOS complaint admissibility', 'OTHER', 'GENERAL_BANKING', 'RBI_SCHEME', 'Reserve Bank Integrated Ombudsman Scheme 2021', '2021-11-12',
     'Use to check whether complaint can be handled under RBI Integrated Ombudsman framework.',
     'Officer should verify if complaint is against RBI regulated entity, deficiency in service, prior approach to entity and exclusion conditions.',
     'rbi ombudsman, rb-ios, cms, deficiency in service, complaint admissibility', 10),

    ('GENERAL_RBI_IOS_30_DAYS', 'Complaint unresolved by bank for 30 days', 'OTHER', 'GENERAL_BANKING', 'RBI_SCHEME', 'Reserve Bank Integrated Ombudsman Scheme 2021', '2021-11-12',
     'Use when customer says bank did not reply or issue remains unresolved after complaint to bank.',
     'Officer should verify bank complaint date, bank response, 30-day period, complaint documents and eligibility for escalation.',
     'bank not replied, 30 days, grievance pending, ombudsman, escalation, cms complaint', 10),

    ('GENERAL_CRPC_EMAIL_PHYSICAL', 'Email and physical complaints to CRPC', 'OTHER', 'GENERAL_BANKING', 'RBI_SCHEME', 'Reserve Bank Integrated Ombudsman Scheme 2021 FAQ', '2021-11-12',
     'Use when complaint source is email or physical letter.',
     'Officer should capture complaint source, sender details, complaint content, regulated entity and mandatory fields for registration.',
     'email complaint, physical complaint, crpc, cms, complaint intake, letter', 8),

    ('GENERAL_BANK_GRIEVANCE_REDRESSAL', 'Bank internal grievance redressal first', 'OTHER', 'GENERAL_BANKING', 'CUSTOMER_SERVICE', 'RBI Customer Service Guidelines', '2015-07-01',
     'Use when customer has not first approached the bank or entity.',
     'Officer should identify whether customer first complained to bank and capture bank complaint reference if available.',
     'grievance redressal, bank nodal officer, complaint form, first approach, branch complaint', 8),

    ('GENERAL_CUSTOMER_SERVICE_BOARD_ANALYSIS', 'Complaint analysis for customer service improvement', 'OTHER', 'GENERAL_BANKING', 'CUSTOMER_SERVICE', 'RBI Customer Service in Banks', '2015-07-01',
     'Use for systemic complaint analytics and repeated complaint categories.',
     'Officer should classify complaint source, frequency, customer service area and recurring issue for reporting.',
     'complaint analysis, systemic issue, customer service, repeated complaints, board reporting', 5),

    ('GENERAL_SAFE_DIGITAL_BANKING', 'Safe digital banking awareness', 'OTHER', 'GENERAL_BANKING', 'RBI_AWARENESS', 'RBI Kehta Hai / Safe Digital Banking', '2024-01-01',
     'Use when complaint involves customer awareness, OTP sharing, phishing or social engineering.',
     'Officer should capture fraud modus operandi, customer reporting time and whether awareness guidance is required.',
     'safe digital banking, otp sharing, phishing, fraud awareness, rbi kehta hai', 6),

    ('GENERAL_FRAUD_RISK_MANAGEMENT', 'Fraud risk management in regulated entities', 'OTHER', 'GENERAL_BANKING', 'RBI_MASTER_DIRECTION', 'RBI Fraud Risk Management FAQs', '2025-04-22',
     'Use when complaint indicates fraud-risk controls or reporting failure by regulated entity.',
     'Officer should verify fraud report, entity response, transaction trail and control failure indicators.',
     'fraud risk, fraud reporting, regulated entity, suspicious transaction, fraud controls', 7),

    ('GENERAL_SENIOR_CITIZEN_SERVICE', 'Senior citizen banking service issue', 'OTHER', 'GENERAL_BANKING', 'CUSTOMER_SERVICE', 'RBI Customer Service Guidelines', '2015-07-01',
     'Use when complaint relates to service difficulty faced by senior citizen or vulnerable customer.',
     'Officer should verify customer category, branch service issue, accessibility concern and priority handling need.',
     'senior citizen, vulnerable customer, branch service, doorstep banking, pensioner', 6);