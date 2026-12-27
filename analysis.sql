-- MySQL 8; import data.csv using Table Data Import Wizard into claims after creating table.
CREATE TABLE claims (claim_id INT PRIMARY KEY, `date` DATE, policy_type VARCHAR(30), claim_amount INT, paid_amount INT, status VARCHAR(30), settlement_days INT);
SELECT COUNT(*) AS records, SUM(claim_amount) AS total_amount, SUM(paid_amount) AS total_paid FROM claims;
SELECT policy_type, COUNT(*) AS records, SUM(claim_amount) AS amount, SUM(paid_amount) AS paid FROM claims GROUP BY policy_type;
SELECT DATE_FORMAT(`date`,'%Y-%m') AS month, SUM(claim_amount) AS amount FROM claims GROUP BY month ORDER BY month;
SELECT status, COUNT(*) AS claims, AVG(NULLIF(settlement_days,0)) AS avg_settlement_days FROM claims GROUP BY status;
