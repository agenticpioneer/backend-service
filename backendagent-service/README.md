# backendagent-service

Single Spring Boot backend service for Agentic Pioneers complaint intake.

## What this project does

1. Reads unread complaint emails from Gmail using IMAP.
2. Saves each email into the `request` table.
3. Uses Spring AI OpenAI-compatible chat client to analyze the complaint.
4. Extracts customer, bank/entity, and complaint details.
5. Creates a complaint if all mandatory fields are present.
6. Sends email notification using the working Gmail SMTP service.

## Package base

```text
in.org.rebit.pioneer
```

## Main modules

```text
common        - config, enums, utilities
email         - Gmail IMAP reader, scheduler, test APIs
request       - request table, APIs, request service
ai            - Spring AI prompt and response parsing
complaint     - complaint creation
notification  - SMTP mail sending
```

## Prerequisites

- Java 21
- Maven
- PostgreSQL running locally
- Gmail App Password
- Spring AI API key for your OpenAI-compatible endpoint

## Database setup

Create database if not already available:

```bash
createdb -U kavya agentic_pioneer
```

Run schema before starting application:

```bash
psql -U kavya -d agentic_pioneer -f src/main/resources/db/schema.sql
```

## Application properties

Update `src/main/resources/application.yml`.

Important values:

```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/agentic_pioneer
    username: kavya
    password: Postgres@123

  mail:
    username: agenticpioneer@gmail.com
    password: ${GMAIL_APP_PASSWORD:}

  ai:
    openai:
      base-url: https://2ba4deroudq53d3h3lusq4gflq0quvyn.lambda-url.ap-south-1.on.aws
      api-key: ${SPRING_AI_API_KEY:}
      chat:
        options:
          model: glm-4-7b-flash

app:
  mail:
    username: agenticpioneer@gmail.com
    password: ${GMAIL_APP_PASSWORD:}
```

Do not hardcode secrets in Git. Set them from terminal:

```bash
export GMAIL_APP_PASSWORD="your_google_app_password"
export SPRING_AI_API_KEY="your_api_key"
```

## Start application

```bash
mvn spring-boot:run
```

## Swagger

```text
http://localhost:8080/swagger-ui.html
```

## Test send email

```http
POST /api/email/send-test
```

```json
{
  "to": "yourmail@gmail.com",
  "subject": "Test Mail",
  "body": "Email service working"
}
```

## Test manual request without Gmail

```http
POST /api/requests/manual
```

```json
{
  "senderEmail": "ramesh.kumar@example.com",
  "subject": "UPI Transaction Failed - Amount Debited but Not Credited",
  "body": "Dear Support Team, Customer Name: Ramesh Kumar Mobile Number: 9876543210 Email Address: ramesh.kumar@example.com Bank Name: ABC Bank Complaint Category: UPI Transaction Reference Number: UPI20260618000123 Issue Description: Amount debited but beneficiary did not receive funds. Regards, Ramesh Kumar"
}
```

The agent scheduler will process this request within `app.agent.processing-delay-ms`.

## Mandatory fields for valid complaint

- customerName
- customerMobile
- customerEmail
- entityName
- complaintCategory
- complaintDescription

If any field is missing, the request becomes `INSUFFICIENT_INFORMATION`.

## Notes

- Liquibase is not used.
- `schema.sql` is provided for manual execution.
- This is not multiple microservices. It is one clean modular Spring Boot service.
- Notification email service is kept simple and close to the previous working project.
