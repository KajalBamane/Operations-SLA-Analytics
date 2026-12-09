-- Operations SLA Analytics
-- Dataset is simulated for portfolio practice. MySQL 8 syntax.
-- Import operations_tickets_simulated.csv into table: operations_tickets

CREATE DATABASE IF NOT EXISTS operations_sla_db;
USE operations_sla_db;

-- Suggested table schema
CREATE TABLE IF NOT EXISTS operations_tickets (
    ticket_id VARCHAR(20) PRIMARY KEY,
    created_at DATETIME NOT NULL,
    resolved_at DATETIME NULL,
    priority VARCHAR(20) NOT NULL,
    category VARCHAR(60) NOT NULL,
    subcategory VARCHAR(60) NOT NULL,
    channel VARCHAR(30) NOT NULL,
    assigned_team VARCHAR(60) NOT NULL,
    customer_type VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL,
    first_response_minutes INT NOT NULL,
    resolution_hours DECIMAL(10,2) NULL,
    sla_target_hours INT NOT NULL,
    sla_breached TINYINT NOT NULL,
    csat_score TINYINT NULL,
    reopen_count INT NOT NULL
);

-- 1. Overall KPI summary
SELECT
  COUNT(DISTINCT ticket_id) AS total_tickets,
  SUM(status = 'Resolved') AS resolved_tickets,
  SUM(status = 'Open') AS open_tickets,
  SUM(status = 'In Progress') AS in_progress_tickets,
  ROUND(100 * AVG(sla_breached), 2) AS sla_breach_rate_pct,
  ROUND(AVG(CASE WHEN status='Resolved' THEN resolution_hours END), 2) AS avg_resolution_hours,
  ROUND(AVG(first_response_minutes)/60, 2) AS avg_first_response_hours
FROM operations_tickets;

-- 2. SLA breach rate by priority
SELECT priority, COUNT(*) AS ticket_count,
       ROUND(100 * AVG(sla_breached), 2) AS sla_breach_rate_pct
FROM operations_tickets
GROUP BY priority
ORDER BY FIELD(priority, 'Critical','High','Medium','Low');

-- 3. Ticket volume and breach trend by month
SELECT DATE_FORMAT(created_at, '%Y-%m') AS ticket_month,
       COUNT(*) AS total_tickets,
       SUM(sla_breached) AS breached_tickets
FROM operations_tickets
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY ticket_month;

-- 4. Category and team analysis
SELECT category, assigned_team, COUNT(*) AS total_tickets,
       ROUND(100 * AVG(sla_breached), 2) AS sla_breach_rate_pct,
       ROUND(AVG(CASE WHEN status='Resolved' THEN resolution_hours END), 2) AS avg_resolution_hours
FROM operations_tickets
GROUP BY category, assigned_team
ORDER BY sla_breach_rate_pct DESC;

-- 5. Tickets with high reopen counts
SELECT ticket_id, priority, category, assigned_team, status, reopen_count
FROM operations_tickets
WHERE reopen_count >= 2
ORDER BY reopen_count DESC, priority;

-- 6. Data quality checks
SELECT ticket_id, COUNT(*) AS duplicate_count
FROM operations_tickets
GROUP BY ticket_id
HAVING COUNT(*) > 1;

SELECT * FROM operations_tickets
WHERE ticket_id IS NULL
   OR priority NOT IN ('Critical','High','Medium','Low')
   OR status NOT IN ('Resolved','Open','In Progress')
   OR sla_target_hours <= 0
   OR first_response_minutes < 0;

-- 7. Resolved ticket SLA breach rate (separate from overall breach rate)
SELECT ROUND(
  100 * SUM(CASE WHEN status='Resolved' AND sla_breached=1 THEN 1 ELSE 0 END)
  / NULLIF(SUM(CASE WHEN status='Resolved' THEN 1 ELSE 0 END), 0), 2
) AS resolved_sla_breach_rate_pct
FROM operations_tickets;
