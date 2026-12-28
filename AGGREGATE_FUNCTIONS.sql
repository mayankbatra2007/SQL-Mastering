-- COUNT(*)	Counts all rows (including NULLs)
-- COUNT(col)	Counts non-NULL values in col

SELECT dept_id,
       COUNT(*) AS total_emp,
       AVG(salary) AS avg_sal
FROM Employees
WHERE status = 'Active'          -- Filters rows BEFORE grouping
GROUP BY dept_id
HAVING COUNT(*) > 5              -- Filters groups AFTER grouping
ORDER BY avg_sal DESC;

-- Overall summary of the Employees table
SELECT COUNT(*)                AS total_rows,
       COUNT(email)            AS non_null_emails,
       COUNT(DISTINCT dept_id) AS unique_depts,
       SUM(salary)             AS total_payroll,
       AVG(salary)             AS avg_salary,
       MIN(salary)             AS lowest_salary,
       MAX(salary)             AS highest_salary
FROM Employees;

-- Sum of only distinct salaries
SELECT SUM(DISTINCT salary) AS distinct_sal_sum
FROM Employees;

SELECT dept_id,
       COUNT(*)    AS emp_count,
       AVG(salary) AS avg_sal,
       SUM(bonus)  AS total_bonus
FROM Employees
WHERE status = 'Active'
GROUP BY dept_id
HAVING COUNT(*) >= 3 AND AVG(salary) > 50000
ORDER BY avg_sal DESC;

-- Standard SQL (works in MySQL, Oracle, SQL Server, PostgreSQL)
SELECT dept_id,
       COUNT(CASE WHEN status = 'Active' THEN 1 END)   AS active_count,
       COUNT(CASE WHEN status = 'Inactive' THEN 1 END) AS inactive_count,
       SUM(CASE WHEN salary >= 60000 THEN salary ELSE 0 END) AS high_earner_payroll
FROM Employees
GROUP BY dept_id;

-- PostgreSQL / SQLite shorthand (FILTER clause)
SELECT dept_id,
       COUNT(*) FILTER (WHERE status = 'Active') AS active_count
FROM Employees
GROUP BY dept_id;
