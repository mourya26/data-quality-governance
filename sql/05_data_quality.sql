USE DATABASE DATA_GOVERNANCE_DB;
USE SCHEMA GOVERNANCE;

CREATE OR REPLACE TABLE DATA_QUALITY_SUMMARY AS
SELECT 
    table_name,
    COUNT(*) AS total_issues,
    COUNT(CASE WHEN severity = 'HIGH' THEN 1 END) AS high_issues
FROM DATA_QUALITY_ISSUES
GROUP BY table_name;

-- Calculate DQ Score
SELECT 
    table_name,
    total_issues,
    100 - (total_issues * 5) AS dq_score
FROM DATA_QUALITY_SUMMARY;

-- Governance Monitoring
SELECT 
    table_name,
    issue_type,
    COUNT(*) AS issue_count
FROM DATA_QUALITY_ISSUES
GROUP BY table_name, issue_type
ORDER BY issue_count DESC;

ALTER TABLE DATA_QUALITY_ISSUES 
ADD COLUMN status STRING DEFAULT 'OPEN';

UPDATE DATA_QUALITY_ISSUES
SET status = 'RESOLVED'
WHERE issue_id = 1;

--Track open vs resolved
SELECT status, COUNT(*)
FROM DATA_QUALITY_ISSUES
GROUP BY status;