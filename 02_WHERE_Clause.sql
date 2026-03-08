/*
========================================================


Description:
This file demonstrates the use of the WHERE clause
with different filtering conditions in SQL.

Concepts Covered:
- Comparison Operators (=, !=, >, >=, <, <=)
- Logical Operators (AND, OR, NOT)
- Pattern Matching using LIKE
- Wildcards (% and _)
========================================================
*/

-- 1️⃣ Select all records from employee_demographics table
SELECT * 
FROM parks_and_recreation.employee_demographics;


-- 2️⃣ Filter by exact match (first_name = 'Jerry')
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE first_name = 'Jerry';


-- 3️⃣ Filter where gender is NOT Male
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE gender != 'Male';


-- 4️⃣ Age greater than 40
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE age > 40;


-- 5️⃣ Age greater than or equal to 40
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE age >= 40;


-- 6️⃣ Age less than 40
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE age < 40;


-- 7️⃣ Age less than or equal to 40
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE age <= 40;


-- 8️⃣ Filter by birth_date after January 1, 1985
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE birth_date > '1985-01-01';


-- 9️⃣ Using AND operator (both conditions must be true)
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE age < 40
AND birth_date > '1985-01-01';


-- 🔟 Using OR operator (either condition can be true)
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE age > 40
OR gender = 'male';


-- 1️⃣1️⃣ Using OR with NOT operator
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE age > 40
OR NOT gender = 'male';


-- 1️⃣2️⃣ Using parentheses for condition grouping
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE (age > 40 AND employee_id <= 5)
OR NOT gender = 'male';


/* 
==============================
LIKE Operator Examples
==============================
%  → Represents any number of characters
_  → Represents exactly one character
*/


-- 1️⃣3️⃣ LIKE without wildcard (acts similar to =)
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'Jer';


-- 1️⃣4️⃣ Names starting with 'Jer'
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'Jer%';


-- 1️⃣5️⃣ Names containing 'er' anywhere
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE '%er%';


-- 1️⃣6️⃣ Names starting with 'a'
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'a%';


-- Names starting with 'a' and exactly 3 letters total
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'a__';


-- 1️⃣8️⃣ Names starting with 'a' and exactly 4 letters total
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'a___';


-- Names starting with 'a' and at least 4 letters
SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE first_name LIKE 'a___%';






