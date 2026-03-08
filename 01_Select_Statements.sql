/*
-------------------------------------------------------

Concepts Covered:
- SELECT *
- Selecting specific columns
- Column calculations
- DISTINCT keyword
-------------------------------------------------------
*/

-- 1️⃣ Select all columns from employee_salary table
-- This query retrieves every column and every row from the table.
SELECT * 
FROM parks_and_recreation.employee_salary;


-- 2️⃣ Select only the first_name column
-- This query retrieves only the first_name of all employees.
SELECT first_name
FROM parks_and_recreation.employee_salary;


-- 3️⃣ Select multiple specific columns
-- This query retrieves first_name and last_name of all employees.
SELECT first_name,
       last_name
FROM parks_and_recreation.employee_salary;


-- 4️⃣ Select columns with a calculated field
-- This query retrieves employee_id, first_name, occupation, salary,
-- and also calculates a derived column:
-- (salary - 20000) * 300
-- This is an example of performing arithmetic operations in SQL.
SELECT employee_id,
       first_name,
       occupation,
       salary,
       (salary - 15000) * 300 
FROM parks_and_recreation.employee_salary;


-- 5️⃣ Select distinct occupation and salary combinations
-- DISTINCT removes duplicate rows from the result set.
-- This query returns unique combinations of occupation and salary.
SELECT DISTINCT occupation,
                salary
FROM parks_and_recreation.employee_salary;