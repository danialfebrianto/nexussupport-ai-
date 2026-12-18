# NexusSupport AI — System Architecture

## 1. Overview

NexusSupport AI is an AI-powered customer support operations system designed to automate ticket processing, customer message analysis, human approval, and notification monitoring.

The system combines n8n, OpenAI, and Supabase to create a structured customer support automation workflow.

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| n8n | Workflow automation and orchestration |
| OpenAI API | Ticket classification, sentiment analysis, and response drafting |
| Supabase | Database and ticket storage |
| PostgreSQL | Structured data management |
| JavaScript | Data transformation and processing |
| GitHub | Source control and project documentation |

## 3. System Architecture

### Workflow 01 — Ticket Intake & AI Processing

Purpose:
- Receive customer support requests through a webhook.
- Normalize and validate incoming data.
- Analyze customer messages using OpenAI.
- Generate structured ticket insights and response drafts.
- Store processed tickets in Supabase.

### Workflow 02 — Human Review & Escalation

Purpose:
- Receive administrator approval decisions.
- Retrieve ticket information from Supabase.
- Validate approval requests.
- Prepare approved responses for delivery.
- Record revision requests and update ticket status.

Note: Customer response delivery is simulated in the current prototype.

### Workflow 03 — Ticket Notification & Monitoring

Purpose:
- Receive ticket notification data.
- Normalize ticket information.
- Detect high-priority tickets and human-review requirements.
- Prepare administrator alerts.
- Store notification logs in Supabase.

Note: The current prototype prepares alert messages and records logs. External notification delivery is not yet implemented.

## 4. Data Flow

Customer
→ Webhook
→ Data Validation
→ OpenAI Analysis
→ Supabase Ticket Storage
→ Human Review
→ Ticket Status Update
→ Notification Processing
→ Notification Log

## 5. Database Structure

### support_tickets

Stores customer information, ticket content, AI analysis, response drafts, priority, and review status.

### notification_logs

Stores notification records associated with support tickets.

## 6. Human-in-the-Loop Design

The system uses human approval before customer responses are considered ready for delivery.

This reduces the risk of sending incorrect or unverified AI-generated responses.

## 7. Current Project Scope

This repository contains a working prototype architecture and workflow definitions.

Production deployment requires additional testing, authentication, error handling, and real notification/email integration.

## 8. Future Improvements

- Gmail or Telegram notification integration.
- Knowledge Base and Retrieval-Augmented Generation (RAG).
- Admin dashboard using Next.js.
- Secure administrator authentication.
- Automated error monitoring.
- Performance and reliability testing.
