USE hr_analytics;

-- ========================================
-- Data Cleaning 
-- ========================================

-- cleaning/data_cleaning_remaining.sql

-- 1. Detect duplicates excluding Employee_id
SELECT 
    Age, Attrition, BusinessTravel, DailyRate, Department, DistanceFromHome,
    Education, EducationField, Gender, JobRole, MonthlyIncome,
    COUNT(*) AS duplicate_count
FROM employee_attrition
GROUP BY
    Age, Attrition, BusinessTravel, DailyRate, Department, DistanceFromHome,
    Education, EducationField, Gender, JobRole, MonthlyIncome
HAVING COUNT(*) > 1;

-- 2. Check NULL values across columns
SELECT 
    SUM(Age IS NULL) AS age_nulls,
    SUM(Attrition IS NULL) AS attrition_nulls,
    SUM(BusinessTravel IS NULL) AS business_travel_nulls,
    SUM(DailyRate IS NULL) AS daily_rate_nulls,
    SUM(Department IS NULL) AS department_nulls,
    SUM(MonthlyIncome IS NULL) AS monthly_income_nulls
FROM employee_attrition;

-- 3. Standardize categorical data: verify values in ENUM/VARCHAR columns
-- Attrition
SELECT DISTINCT Attrition FROM employee_attrition;
-- Gender
SELECT DISTINCT Gender FROM employee_attrition;
-- OverTime
SELECT DISTINCT OverTime FROM employee_attrition;
-- BusinessTravel
SELECT DISTINCT BusinessTravel FROM employee_attrition;
-- MaritalStatus
SELECT DISTINCT MaritalStatus FROM employee_attrition;
-- Department
SELECT DISTINCT Department FROM employee_attrition;

-- 4. Validate numeric ranges
-- Age (18-65)
SELECT Employee_id, Age FROM employee_attrition WHERE Age < 18 OR Age > 65;
-- YearsAtCompany (>=0)
SELECT Employee_id, YearsAtCompany FROM employee_attrition WHERE YearsAtCompany < 0;
-- MonthlyIncome (>0)
SELECT Employee_id, MonthlyIncome FROM employee_attrition WHERE MonthlyIncome <= 0;
-- PercentSalaryHike (0-100)
SELECT Employee_id, PercentSalaryHike FROM employee_attrition WHERE PercentSalaryHike < 0 OR PercentSalaryHike > 100;

-- 5. Logical consistency checks
-- YearsInCurrentRole <= YearsAtCompany
SELECT Employee_id, YearsInCurrentRole, YearsAtCompany
FROM employee_attrition
WHERE YearsInCurrentRole > YearsAtCompany;

-- 6. Derived columns
-- Age groups (e.g., <30, 30-40, 41-50, >50)
SELECT *,
CASE 
    WHEN Age < 30 THEN '<30'
    WHEN Age BETWEEN 30 AND 40 THEN '30-40'
    WHEN Age BETWEEN 41 AND 50 THEN '41-50'
    ELSE '>50'
END AS AgeGroup
FROM employee_attrition;

-- Income bands (example quartiles)
SELECT *,
CASE 
    WHEN MonthlyIncome < 3000 THEN 'Low'
    WHEN MonthlyIncome BETWEEN 3000 AND 6000 THEN 'Medium'
    WHEN MonthlyIncome BETWEEN 6001 AND 10000 THEN 'High'
    ELSE 'Very High'
END AS IncomeBand
FROM employee_attrition;

-- Attrition flag numeric
SELECT *,
CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END AS AttritionFlag
FROM employee_attrition;