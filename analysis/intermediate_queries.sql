USE hr_analytics;

-- =============================
-- Intermediate Level
-- =============================

-- 1. Attrition rate by department
SELECT 
    Department,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_percentage
FROM employee_attrition
GROUP BY Department
ORDER BY attrition_percentage DESC;

-- 2. Top 5 job roles with highest attrition
SELECT 
    JobRole,
    COUNT(*) AS total_leavers
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY total_leavers DESC
LIMIT 5;

-- 3. Compare average income of employees who left vs stayed
SELECT 
    Attrition,
    ROUND(AVG(MonthlyIncome), 0) AS avg_monthly_income
FROM employee_attrition
GROUP BY Attrition;

-- 4. Employees with >10 years at company but still left.
SELECT 
    Employee_id, Age, JobRole, YearsAtCompany, Attrition
FROM employee_attrition
WHERE YearsAtCompany > 10 AND Attrition = 'Yes';

-- 5. Average age by job level.
SELECT 
    JobLevel,
    ROUND(AVG(Age), 1) AS avg_age
FROM employee_attrition
GROUP BY JobLevel
ORDER BY JobLevel;






