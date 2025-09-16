-- Hospital Analytics Project
-- Author: Binayak Mukherjee
-- Date: 2025-09-16
-- Description: Analysis of hospital dataset using MySQL Workbench

-- Create a new table
CREATE DATABASE hospital_db;
USE hospital_db;
CREATE TABLE patients (
    Primary_id INT AUTO_INCREMENT PRIMARY KEY,
    Patient_ID INT,
    Age INT,
    Gender VARCHAR(10),
    Conditions VARCHAR(100),
    Procedures VARCHAR(100),
    Cost INT,
    Length_of_Stay INT,
    Readmission VARCHAR(5),
    Outcome VARCHAR(20),
    Satisfaction TINYINT
);

-- Data imported from hospital_data.csv using MySQL Workbench import wizard
-- Verification of data import
SELECT 
    *
FROM
    patients
LIMIT 10;

-- Number of patients
SELECT 
    COUNT(*) AS total_patients
FROM
    patients;

-- Gender distribution
SELECT 
    Gender, COUNT(*) AS count
FROM
    patients
GROUP BY Gender;

-- Age statistics
SELECT 
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    AVG(Age) AS avg_age
FROM
    patients;

-- Satisfaction distribution(by counts)
SELECT 
    Satisfaction, COUNT(*) AS count
FROM
    patients
GROUP BY Satisfaction
ORDER BY Satisfaction;

-- Satisfaction distribution(by average)
SELECT 
    (SELECT 
            SUM(Satisfaction)
        FROM
            patients) / (SELECT 
            COUNT(*)
        FROM
            patients) AS average_satisfaction;

-- Readmission counts
SELECT 
    Readmission, COUNT(*) AS total
FROM
    patients
GROUP BY Readmission;

-- Outcome counts
SELECT 
    Outcome, COUNT(*) AS total
FROM
    patients
GROUP BY Outcome;

-- Average cost and length of stay
SELECT 
    AVG(cost) AS average_cost,
    AVG(Length_of_Stay) AS avg_len_of_stay
FROM
    patients;

-- Avg cost by procedure
SELECT 
    Procedures, ROUND(AVG(Cost),0) AS total_cost
FROM
    patients
GROUP BY Procedures
ORDER BY total_cost DESC;

-- Average length of stay by condition:
SELECT 
    Conditions, AVG(Length_of_Stay) AS avg_stay
FROM
    patients
GROUP BY Conditions
ORDER BY avg_stay DESC;

-- Cost vs. Length of Stay:
SELECT 
    CASE
        WHEN Cost BETWEEN 100 AND 2000 THEN '100-2000'
        WHEN COST BETWEEN 2001 AND 4000 THEN '2001-4000'
        WHEN COST BETWEEN 4001 AND 8000 THEN '4001-8000'
        ELSE '8001-12000'
    END AS cost_distribution,
    AVG(Length_of_Stay) AS Avg_length_of_stay
FROM
    patients
GROUP BY cost_distribution
ORDER BY cost_distribution;

-- Average satisfaction by outcome:
SELECT 
    Outcome, ROUND(AVG(Satisfaction),1) AS avg_satisfaction
FROM
    patients
GROUP BY Outcome;

-- Readmission rate by condition:
SELECT 
    Conditions,
    COUNT(*) AS total,
    SUM(CASE
        WHEN Readmission = 'Yes' THEN 1
        ELSE 0
    END) / COUNT(*) * 100 AS readmission_rate
FROM
    patients
GROUP BY Conditions
ORDER BY readmission_rate DESC;

-- Top 5 most expensive procedures:
SELECT 
    Procedures,
    ROUND(AVG(Cost), 1) AS average_cost,
    COUNT(*) AS total_cases
FROM
    patients
GROUP BY Procedures
ORDER BY average_cost DESC
LIMIT 5;

-- Age group analysis:
SELECT 
    CASE
        WHEN Age < 20 THEN '0-19'
        WHEN Age BETWEEN 20 AND 39 THEN '20-39'
        WHEN Age BETWEEN 40 AND 59 THEN '40-59'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS count
FROM
    patients
GROUP BY age_group;

-- Age group wise conditions and case counts:
SELECT 
    CASE
        WHEN Age < 20 THEN '0-19'
        WHEN Age BETWEEN 20 AND 39 THEN '20-39'
        WHEN Age BETWEEN 40 AND 59 THEN '40-59'
        ELSE '60+'
    END AS age_group,
    Conditions,
    COUNT(*) AS total_cases
FROM
    patients
GROUP BY age_group , Conditions
ORDER BY age_group , total_cases DESC;

