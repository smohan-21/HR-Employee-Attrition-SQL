USE hr_analytics;

-- =============================
-- Advanced Level
-- =============================

-- 1. Rank departments by attrition rate (using window function)
WITH dept_attrition AS (
    SELECT 
        Department,
        ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
    FROM employee_attrition
    GROUP BY Department
)
SELECT
    Department,
    attrition_rate,
    RANK() OVER (ORDER BY attrition_rate DESC) AS department_rank
FROM dept_attrition;



-- 2. Correlation insight: Overtime vs Attrition
SELECT 
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS total_leavers,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS attrition_percentage
FROM employee_attrition
GROUP BY OverTime;

-- 3. Identify high-risk employee segments (multi-factor)
SELECT 
    Employee_id,
    Age,
    Department,
    JobRole,
    MonthlyIncome,
    YearsAtCompany,
    OverTime,
    Attrition
FROM employee_attrition
WHERE 
    OverTime = 'Yes'
    AND YearsAtCompany <= 3
    AND MonthlyIncome < (SELECT ROUND(AVG(MonthlyIncome),0) FROM employee_attrition)
    AND Attrition='Yes';
