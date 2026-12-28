-- All columns
SELECT * FROM Employees;

-- Specific columns with aliases
SELECT emp_name AS name, salary * 12 AS annual_salary
FROM Employees;

-- Unique values only
SELECT DISTINCT dept_id FROM Employees;

-- Comparison & logical operators
SELECT * FROM Employees
WHERE dept_id = 10 AND salary >= 50000 AND status <> 'Inactive';

-- Range (inclusive)
SELECT * FROM Employees
WHERE salary BETWEEN 40000 AND 80000;

-- List matching
SELECT * FROM Employees
WHERE dept_id IN (10, 20, 30);

-- Pattern matching (% = 0+ chars, _ = exactly 1 char)
SELECT * FROM Employees
WHERE emp_name LIKE 'A%'         -- Starts with A
   OR emp_name LIKE '_a%';       -- Second letter is a

-- NULL checks (never use = NULL)
SELECT * FROM Employees
WHERE email IS NULL;

-- Multi-column sort
SELECT emp_name, dept_id, salary
FROM Employees
ORDER BY dept_id ASC, salary DESC;

-- MySQL / PostgreSQL / SQLite
SELECT * FROM Employees
ORDER BY salary DESC
LIMIT 5 OFFSET 10;               -- Skips first 10, returns next 5

-- Standard SQL / Oracle 12c+ / SQL Server
SELECT * FROM Employees
ORDER BY salary DESC
OFFSET 10 ROWS FETCH NEXT 5 ROWS ONLY;

