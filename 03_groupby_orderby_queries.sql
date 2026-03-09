/*
========================================================

Description:
This file demonstrates how to use GROUP BY, aggregate
functions, and ORDER BY to summarize and sort data.

Concepts Covered:
- GROUP BY
- Aggregate Functions (AVG, MAX, MIN, COUNT)
- ORDER BY
- ASC and DESC sorting
- Sorting using column positions
========================================================
*/


-- Retrieve all records from employee_demographics table
SELECT *
FROM employee_demographics;


-- GROUP BY gender
-- Groups rows based on gender and returns unique gender values
SELECT gender
FROM employee_demographics
GROUP BY gender;


-- GROUP BY with aggregate functions
-- Calculates statistics for each gender group
-- AVG(age)  → Average age
-- MAX(age)  → Maximum age
-- MIN(age)  → Minimum age
-- COUNT(age) → Number of employees
SELECT gender,
       AVG(age) AS average_age,
       MAX(age) AS max_age,
       MIN(age) AS min_age,
       COUNT(age) AS total_employees
FROM employee_demographics
GROUP BY gender;


-- ===============================
-- ORDER BY Examples
-- ===============================


-- Sort records by first_name in ascending order (A → Z)
SELECT *
FROM employee_demographics
ORDER BY first_name ASC;


-- Sort records by first_name in descending order (Z → A)
SELECT *
FROM employee_demographics
ORDER BY first_name DESC;


-- Sort records by gender
-- Default sorting is ASC (alphabetical order)
SELECT *
FROM employee_demographics
ORDER BY gender;


-- Sort by multiple columns
-- First sort by gender, then by age
SELECT *
FROM employee_demographics
ORDER BY gender, age;


-- Sort by gender, then by age in descending order
SELECT *
FROM employee_demographics
ORDER BY gender, age DESC;


-- ORDER BY using column numbers
-- 5 refers to the 5th column
-- 4 refers to the 4th column
-- Sorting will happen first by column 5 then column 4
SELECT *
FROM employee_demographics
ORDER BY 5, 4;