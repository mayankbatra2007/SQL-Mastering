-- INNER JOIN: matching rows in both tables
SELECT e.emp_name, d.dept_name
FROM Employees e
INNER JOIN Departments d ON e.dept_id = d.dept_id;

-- LEFT JOIN: all rows from left table + matching from right
SELECT d.dept_name, e.emp_name
FROM Departments d
LEFT JOIN Employees e ON d.dept_id = e.dept_id;

-- RIGHT JOIN: all rows from right table + matching from left
SELECT d.dept_name, e.emp_name
FROM Departments d
RIGHT JOIN Employees e ON d.dept_id = e.dept_id;

-- FULL OUTER JOIN: all rows from both tables (not natively supported in MySQL)
SELECT d.dept_name, e.emp_name
FROM Departments d
FULL OUTER JOIN Employees e ON d.dept_id = e.dept_id;

-- CROSS JOIN: Cartesian product (every row paired with every row)
SELECT e.emp_name, d.dept_name
FROM Employees e
CROSS JOIN Departments d;

-- SELF JOIN: table joined to itself (e.g., employee and manager)
SELECT e.emp_name AS employee, m.emp_name AS manager
FROM Employees e
LEFT JOIN Employees m ON e.manager_id = m.emp_id;
