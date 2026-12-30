-- UNION: combines results and removes duplicates
SELECT emp_id FROM Employees
UNION
SELECT emp_id FROM New_Hires;

-- UNION ALL: combines results and keeps duplicates (faster)
SELECT emp_id FROM Employees
UNION ALL
SELECT emp_id FROM New_Hires;

-- INTERSECT: rows common to both queries (Oracle/PostgreSQL/SQL Server/MySQL 8.0.31+)
SELECT emp_id FROM Employees
INTERSECT
SELECT emp_id FROM New_Hires;

-- EXCEPT (MINUS in Oracle): rows in first query but not second
SELECT emp_id FROM Employees
EXCEPT
SELECT emp_id FROM Archive_Employees;
      
        
        