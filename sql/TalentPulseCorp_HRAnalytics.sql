CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    age INT,
    gender VARCHAR(10),
    department VARCHAR(50),
    monthly_income DECIMAL(10,2),
    overtime VARCHAR(5),
    years_at_company INT,
    attrition VARCHAR(5) -- 'Yes' if resigns, 'No' if stays
);

INSERT INTO employees VALUES 
(1, 41, 'Female', 'Sales', 5993.00, 'Yes', 6, 'Yes'),
(2, 49, 'Male', 'R&D', 5130.00, 'No', 10, 'No'),
(3, 37, 'Male', 'R&D', 2090.00, 'Yes', 0, 'Yes'),
(4, 33, 'Female', 'R&D', 2909.00, 'Yes', 8, 'No'),
(5, 27, 'Male', 'Research', 3468.00, 'No', 2, 'No'),
(6, 32, 'Male', 'Sales', 3068.00, 'No', 7, 'No'),
(7, 59, 'Female', 'Research', 2670.00, 'No', 1, 'No'),
(8, 30, 'Male', 'R&D', 4193.00, 'No', 9, 'No'),
(9, 38, 'Male', 'Sales', 5237.00, 'No', 7, 'No'),
(10, 36, 'Male', 'R&D', 5237.00, 'No', 6, 'No'),
(11, 35, 'Male', 'Sales', 2426.00, 'Yes', 1, 'Yes'),
(12, 29, 'Female', 'R&D', 4193.00, 'Yes', 3, 'No'),
(13, 31, 'Male', 'Sales', 7337.00, 'No', 4, 'No'),
(14, 34, 'Male', 'Research', 2661.00, 'Yes', 4, 'No'),
(15, 28, 'Male', 'R&D', 2028.00, 'Yes', 5, 'Yes'),
(16, 29, 'Female', 'Sales', 9980.00, 'No', 10, 'No'),
(17, 32, 'Female', 'R&D', 3298.00, 'Yes', 2, 'Yes'),
(18, 22, 'Male', 'Sales', 2935.00, 'No', 2, 'No'),
(19, 53, 'Female', 'Sales', 15427.00, 'No', 25, 'No'),
(20, 38, 'Male', 'R&D', 3944.00, 'Yes', 3, 'No');


SELECT 
    department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END) AS total_left,
    ROUND((SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*))*100,2) as attrition_rate
FROM employees
Group by department;


SELECT
    attrition,
    ROUND(AVG(monthly_income),2) as average_income,
    COUNT(*) AS employee_count
from employees
GROUP BY attrition;



SELECT 
    overtime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS total_left,
    ROUND((SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2) AS attrition_rate
FROM employees
GROUP BY overtime;


