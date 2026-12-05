-- Watson Healthcare | supplemental, read-only analytical queries
-- PostgreSQL: use the employee_attrition table created during the Neon import.
-- Quoted field names match the original CSV. No credentials are required in this file.

-- 01 - Data validation
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT "EmployeeID") AS unique_employee_ids,
       COUNT(*) - COUNT(DISTINCT "EmployeeID") AS duplicate_id_rows,
       SUM(CASE WHEN "Attrition" IS NULL OR "Attrition" NOT IN ('Yes','No') THEN 1 ELSE 0 END) AS invalid_attrition
FROM employee_attrition;

-- 02 - Overall KPIs
SELECT COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       SUM(CASE WHEN "Attrition" = 'No' THEN 1 ELSE 0 END) AS employees_retained,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0), 2) AS attrition_rate_pct
FROM employee_attrition;

-- 03 - Department
SELECT "Department" AS category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY "Department"
ORDER BY attrition_rate_pct DESC, category;

-- 04 - Overtime
SELECT "OverTime" AS category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY "OverTime"
ORDER BY attrition_rate_pct DESC, category;

-- 05 - Job role
SELECT "JobRole" AS category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY "JobRole"
ORDER BY attrition_rate_pct DESC, category;

-- 06 - Work-life balance
SELECT "WorkLifeBalance" AS category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY "WorkLifeBalance"
ORDER BY attrition_rate_pct DESC, category;

-- 07 - Job level
SELECT "JobLevel" AS category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY "JobLevel"
ORDER BY attrition_rate_pct DESC, category;

-- 08 - Training sessions
SELECT "TrainingTimesLastYear" AS category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY "TrainingTimesLastYear"
ORDER BY attrition_rate_pct DESC, category;

-- 09 - Gender
SELECT "Gender" AS category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY "Gender"
ORDER BY attrition_rate_pct DESC, category;

-- 10 - Education
SELECT "Education" AS category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY "Education"
ORDER BY attrition_rate_pct DESC, category;

-- 11 - Age bands (notebook definitions)
WITH grouped AS (
    SELECT CASE WHEN "Age" <= 25 THEN '18-25'
               WHEN "Age" <= 35 THEN '26-35'
               WHEN "Age" <= 45 THEN '36-45'
               WHEN "Age" <= 55 THEN '46-55'
               ELSE '56-60' END AS category, "Attrition"
    FROM employee_attrition
)
SELECT category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM grouped GROUP BY category ORDER BY attrition_rate_pct DESC, category;

-- 12 - Tenure bands (notebook definitions)
WITH grouped AS (
    SELECT CASE WHEN "YearsAtCompany" <= 1 THEN '0-1 years'
               WHEN "YearsAtCompany" <= 3 THEN '2-3 years'
               WHEN "YearsAtCompany" <= 5 THEN '4-5 years'
               WHEN "YearsAtCompany" <= 10 THEN '6-10 years'
               WHEN "YearsAtCompany" <= 20 THEN '11-20 years'
               ELSE '21-40 years' END AS category, "Attrition"
    FROM employee_attrition
)
SELECT category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM grouped GROUP BY category ORDER BY attrition_rate_pct DESC, category;

-- 13 - Income bands (notebook definitions)
WITH grouped AS (
    SELECT CASE WHEN "MonthlyIncome" <= 2999 THEN 'Below 3,000'
               WHEN "MonthlyIncome" <= 4999 THEN '3,000-4,999'
               WHEN "MonthlyIncome" <= 9999 THEN '5,000-9,999'
               WHEN "MonthlyIncome" <= 14999 THEN '10,000-14,999'
               ELSE '15,000 and above' END AS category, "Attrition"
    FROM employee_attrition
)
SELECT category, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM grouped GROUP BY category ORDER BY attrition_rate_pct DESC, category;

-- 14 - Share of departures and department ranking (CTE + window functions)
WITH department AS (
    SELECT "Department" AS department, COUNT(*) AS total_employees,
           SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left
    FROM employee_attrition GROUP BY "Department"
), rates AS (
    SELECT *, 100.0 * employees_left / NULLIF(total_employees,0) AS rate
    FROM department
)
SELECT department, total_employees, employees_left, ROUND(rate,2) AS attrition_rate_pct,
       ROUND(100.0 * employees_left / NULLIF(SUM(employees_left) OVER (),0),2) AS share_of_departures_pct,
       DENSE_RANK() OVER (ORDER BY rate DESC) AS rate_rank
FROM rates ORDER BY rate_rank;

-- 15 - Groups above overall rate (HAVING)
SELECT "JobRole" AS job_role, COUNT(*) AS total_employees,
       SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0),2) AS attrition_rate_pct
FROM employee_attrition GROUP BY "JobRole"
HAVING 1.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0) >
       (SELECT 1.0 * SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*),0) FROM employee_attrition)
ORDER BY attrition_rate_pct DESC;
