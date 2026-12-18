
-- NexusSupport AI
-- Database Schema

-- 1. Support Tickets
CREATE TABLE public.support_tickets (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  customer_name TEXT NOT NULL,
  email TEXT NOT NULL,
  subject TEXT NOT NULL,
  message TEXT NOT NULL,
  order_id TEXT NOT NULL,
  category TEXT,
  sentiment TEXT,
  priority TEXT,
  summary TEXT,
  recommended_action TEXT,
  response_draft TEXT,
  requires_human_review BOOLEAN DEFAULT TRUE,
  status TEXT DEFAULT 'pending_review',
  revision_note TEXT
);

-- 2. Notification Logs
CREATE TABLE public.notification_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  ticket_id UUID,
  notification_type TEXT NOT NULL,
  notification_status TEXT NOT NULL,
  alert_message TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Relationship
ALTER TABLE public.notification_logs
ADD CONSTRAINT notification_logs_ticket_id_fkey
FOREIGN KEY (ticket_id)
REFERENCES public.support_tickets(id)
ON DELETE SET NULL;
