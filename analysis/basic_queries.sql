USE hr_analytics;

-- =============================
-- Basic Level
-- =============================

-- 1. Total employees are present in the dataset?
SELECT COUNT(*) as total_employees
FROM employee_attrition;

-- 2. Percentage of Employees Who Left
SELECT 
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_percentage
FROM employee_attrition;

-- 3. Employees Department-Wise
SELECT Department, COUNT(*) AS total_employees
FROM employee_attrition
GROUP BY Department
ORDER BY total_employees DESC;

-- 4. Average Monthly Income by Job Role
SELECT JobRole, ROUND(AVG(MonthlyIncome), 0) AS average_income
FROM employee_attrition
GROUP BY JobRole
ORDER BY average_income DESC;

-- 5. List distinct job roles available.
SELECT DISTINCT JobRole
FROM employee_attrition
ORDER BY JobRole;

