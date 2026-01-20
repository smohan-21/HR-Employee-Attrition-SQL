USE hr_analytics;

-- ============================================
-- Data Load Validation Checks
-- ============================================

-- 1. Row count validation
SELECT COUNT(*) AS total_rows
FROM employee_attrition;

-- 2. Sample data check
SELECT EnvironmentSatisfaction
FROM employee_attrition
LIMIT 5;

-- 3. Primary key auto-increment check
SELECT Employee_id
FROM employee_attrition
LIMIT 5;

-- 4. Attrition distribution sanity check
SELECT Attrition, COUNT(*) AS total_attrition
FROM employee_attrition
GROUP BY Attrition;
