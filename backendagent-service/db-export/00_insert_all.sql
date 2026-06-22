-- Combined data insertion script for agentic_pioneer database
-- Order respects foreign key dependencies: request -> complaint, agent_decision_log -> notification_log
BEGIN;

\i request_insert.sql
\i complaint_insert.sql
\i agent_decision_log_insert.sql
\i notification_log_insert.sql

COMMIT;
