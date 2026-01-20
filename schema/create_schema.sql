--  Create database
CREATE DATABASE IF NOT EXISTS hr_analytics;

USE hr_analytics;

-- Create table
CREATE TABLE IF NOT EXISTS employee_attrition (
	Employee_id INT AUTO_INCREMENT PRIMARY KEY,
    Age INT NOT NULL,
    Attrition ENUM ('Yes', 'No') NOT NULL,
    BusinessTravel VARCHAR(100) NOT NULL,
    DailyRate INT NOT NULL,
    Department VARCHAR(100) NOT NULL,
    DistanceFromHome INT NOT NULL,
    Education TINYINT NOT NULL,
    EducationField VARCHAR(100) NOT NULL,
    EmployeeCount TINYINT NOT NULL,
    EmployeeNumber INT NOT NULL,
    EnvironmentSatisfaction INT NOT NULL,
    Gender ENUM ('Male', 'Female') NOT NULL,
    HourlyRate INT NOT NULL,
    JobInvolvement INT NOT NULL,
    JobLevel TINYINT NOT NULL,
	JobRole VARCHAR(100) NOT NULL,
    JobSatisfaction INT NOT NULL,
    MaritalStatus VARCHAR(50) NOT NULL,
    MonthlyIncome INT NOT NULL,
    MonthlyRate INT NOT NULL,
    NumCompaniesWorked TINYINT NOT NULL,
    Over18 ENUM ('Y', 'N') NOT NULL, 
    OverTime ENUM ('Yes', 'No') NOT NULL,
    PercentSalaryHike TINYINT NOT NULL,
    PerformanceRating TINYINT NOT NULL,
    RelationshipSatisfaction INT NOT NULL, 
    StandardHours INT NOT NULL,
    StockOptionLevel TINYINT NOT NULL,
    TotalWorkingYears INT NOT NULL,
    TrainingTimesLastYear INT NOT NULL,
    WorkLifeBalance INT NOT NULL,
    YearsAtCompany INT NOT NULL,
    YearsInCurrentRole INT NOT NULL,
    YearsSinceLastPromotion INT NOT NULL,
    YearsWithCurrManager INT NOT NULL
);

