-- Health Care Operations Analytics
-- Based on the documented checks in the source article.
-- The article names the patient_visits table and documents the outcomes,
-- but it does not publish the exact original query text.

-- 1) Check for duplicate records.
SELECT
    <duplicate_columns>,
    COUNT(*) AS duplicate_count
FROM patient_visits
GROUP BY <duplicate_columns>
HAVING COUNT(*) > 1;

-- Documented result: no duplicate records were identified.

-- 2) Check for NULL visit reasons.
SELECT COUNT(*) AS missing_visit_reason_count
FROM patient_visits
WHERE visit_reason IS NULL;

-- 3) Replace missing visit reasons with Unknown.
UPDATE patient_visits
SET visit_reason = 'Unknown'
WHERE visit_reason IS NULL;
