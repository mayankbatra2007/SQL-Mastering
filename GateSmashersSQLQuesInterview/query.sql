-- Q1
-- write a query to display all engineering employees orederd
-- by salary from highest to lowest
-- emp_id, employee_name, dept_name, salary, manager_id
-- tuples -> 5 -> cardinality
-- attribute -> 5 -> degree
-- ANS
SELECT emp_name, salary
FROM Employee
WHERE dept_name = 'Engineering'
ORDER BY salary DESC;

-- Q2
-- write a query to find the no of employees in each dept
SELECT dept_name, COUNT(*) AS employee_count
FROM Employee
GROUP BY dept_name;

-- Q3 dept in which employee more than 2
SELECT dept_name, COUNT(*) AS employee_count
FROM Employee
GROUP BY dept_name
HAVING COUNT(*) > 2;

-- Q4 find the second highest distinct salary
SELECT distinct MAX(salary) AS second_highest_salary
FROM Employee
WHERE salary < (
    SELECT MAX(salary) FROM Employee;
);

-- Q5 find the employees earning more than the company avg salary
SELECT emp_name, salary
FROM Employee
WHERE salary > (
    SELECT AVG(salary)
    FROM Employee
);

-- Q6 find the highest salary in each dept
SELECT dept_name, MAX(salary) AS high_salary
FROM Employee
GROUP BY dept_name;

-- Q7 find the employee whose salary greater than their manager salary
SELECT e.emp_name, e.salary, m.emp_name AS manager_name, m.salary AS manager_salary
FROM Employee e JOIN Employee m
ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;

-- Q8 display each order with customer name
-- customer table -> cust_id, cust_name, city
-- orders table -> order_id, cust_id, amount, status
SELECT c.cust_name, o.order_id, o.amount, o.status 
FROM Customers c
INNER JOIN Order o
ON c.cust_id = o.cust_id

-- Q9 customers who never placed order
SELECT c.cust_id, c.cust_name
FROM Customers c
LEFT JOIN Orders o
ON c.cust_id = o.cust_id
WHERE o.order_id IS NULL;

-- Q10 customers who placed more than one order
SELECT c.cust_id, COUNT(o.order_id) AS order_count
FROM Customers c
INNER JOIN Orders o
ON c.cust_id = o.cust_id
GROUP BY c.cust_id
HAVING COUNT(o.order_id) > 1;

-- Q11 find the highest spending customer only on delivered orders
SELECT c.cust_id, SUM(o.amount) AS total_spending
FROM Customers c
INNER JOIN Orders o
ON c.cust_id = o.cust_id
WHERE o.status = 'Delivered'
GROUP BY c.cust_id
ORDER BY total_spending DESC
LIMIT 1;

-- Q12 a table has 100 million records. u want to remove all rows as quickly as possible
-- while keeping the table, which sql cmd will u use ??
-- use TRUNCATE when all rows must be removed quickly
-- it keeps the structure but removes the data
-- faster than delete
-- TRUNCATE -> NOT RECOVER DLT DATA
-- DELETE -> RECOVER DLT DATA
TRUNCATE TABLE Employee;

-- Q13 a new intern should only be able to view the employee table but should not modify it.
-- which sql cmd will u use
-- use GRANT to give specific access
-- select permission allows reading data from employees
-- do not grant insert, update, delete permissions
GRANT SELECT ON Employees TO intern_user;
-- REVOKE -> REV OF THIS CMD

-- Q14 a report missing values across primary_phone, alternate_phone,
-- emergency_phone. how would u return the first available value show 
-- 'not available' when all three are null
-- COALESCE returns the first non null value
-- useful when muliple optional cols can contain the req value
SELECT customer_name, COALESCE(primary_phone, alternate_phone, emergency_phone, 'not available')
AS contact_phone
FROM Customers;

-- Q15 salary report must classify employees into low, medium, high salary bands inside the select
-- output which conditional expressions would u use and why is it preferbale to if there
SELECT employee_name, salary, 
       CASE 
           WHEN salary >= 8000 THEN 'High'
           WHEN salary >= 5000 THEN 'Medium'
           ELSE 'Low'
        END AS salary_band
FROM Employee;

-- Q16 a percentage calc divides achieved_sales by target_sales, but some targets are zero. how would you 
-- prevent a divide by zero error while preserving those rows
-- NULLIF(target_sales, 0) turns zero into NULL
SELECT emp_id,
achieved_sales * 100.0 / NULLIF(target_sales, 0) AS achievement_pct
FROM sales_target;