-- Create table suppliers with constraints (supplier_id, supplier_name, phone, city, rating).
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(50) NOT NULL,
    phone CHAR(10) UNIQUE,
    city VARCHAR(20) DEFAULT 'Mohali',
    rating DECIMAL(2,1)
);

-- Alter customers to add email and loyalty_points
ALTER TABKLE customers
ADD COLUMN email VARCHAR(60),
ADD COLUMN loyality_points INT DEFAULT 0;

-- Create feedback without constraints, then use ALTER TABLE to add PK and two named FKs.
CREATE TABLE feedback(
    feedback_id INT,
    customer_id INT,
    product_id INT,
    comments VARCHAR(200)
);
ALTER TABLE feedback
ADD PRIMARY KEY (feedback_id),
ADD CONSTRAINT fk_fb_cust FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
ADD CONSTRAINT fk_fb_prod FOREIGN KEY (product_id) REFERENCES products(product_id);

-- : Insert three new products in a single INSERT statement.
INSERT INTO products 
(product_id, product_name, category, price, stock)
VALUES
(7, 'Headphones', 'Accessories', 1500, 40),
(8, 'Router', 'Networking', 2200, 25),
(9, 'Printer', 'Computers', 8000, 6);

-- Give IT department (dept_id = 20) employees earning < 80000 a 10% raise
UPDATE employees
SET salary = salary * 1.10
WHERE dept_id = 20 AND salary < 80000;

-- Delete every 'Cancelled' order along with its order_items rows.
DELETE FROM order_items
WHERE order_id IN (
    SELECT order_id
    FROM orders
    WHERE status = 'Cancelled'
);
DELETE FROM orders
WHERE status = 'Cancelled';

-- HR wants employees who live in Delhi or Pune and earn between 45000 and 70000 (both included). Show emp_name, city and salary, highest salary first.
SELECT emp_name, city , salary
FROM employees
WHERE city IN ('Delhi', 'Pune')
AND salary BETWEEN (45000, 70000)
ORDER BY salary DESC;

-- he manager wants a quick look at the three most expensive products. Show product_name and price, most expensive first.
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 3;

-- List the Delivered orders placed from 2026-10-03 to 2026-10-12 (both dates included). Show order_id, order_date and the date written like 09-Oct-2026 as formatted_date. Oldest order first.
SELECT order_id, order_date,
       DATE_FORMAT(order_date, '%d-%b-%Y') AS formatted_date
FROM orders
WHERE status = 'Delivered'
AND order_date BETWEEN '2026-10-03' AND '2026-10-12'
ORDER BY order_date ASC;

-- The CFO wants one row with: total number of employees (emp_count), total salary (total_salary), average salary rounded to 2 decimals (avg_salary), lowest (min_salary) and highest salary (max_salary)
SELECT 
      COUNT(*) AS emp_count,
      SUM(salary) AS total_salary,
      ROUND(AVG(salary), 2) AS avg_salary,
      MIN(salary) AS min_salary,
      MAX(salary) AS max_salary
FROM employees;

-- Show dept_id, number of employees (emp_count) and average salary (avg_salary, 2 decimals) for every department whose average salary is more than 55000. Employees without department must be ignored. Highest average first.
SELECT dept_id, COUNT(*) AS emp_count, ROUND(AVG(salary), 2) AS avg_salary
FROM employees
WHERE dept_id IS NOT NULL
GROUP BY dept_id
HAVING AVG(salary) > 55000
ORDER BY avg_salary DESC;

-- Value of an order line = qty * price. For Delivered orders only, show each customer_name with total_spent (sum of line values). Keep customers who spent more than 10000 and show the biggest spender first
SELECT c.customer_name, SUM(oi.qty * p.price) AS total_spent
FROM Customers C
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON p.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.qty * p.price) > 10000
ORDER BY total_spent DESC;

-- Show every order with the customer's name: order_id, customer_name, order_date and status, ordered by order_id.
SELECT o.order_id, c.customer_name, o.order_date, o.status 
FROM orders o 
JOIN customer c 
ON c.customer_id = o.customer_id
ORDER BY o.orderd_id;

-- Marketing wants to send a coupon to customers who have not placed a single order. Show customer_id and customer_name of such customers using a LEFT JOIN
SELECT c.customer_id, c.customer_name
FROM customer C
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- Show all employees with their department name AND all departments even if they have no employee, and employees even if they have no department. MySQL has no FULL JOIN, so combine a LEFT JOIN and a RIGHT JOIN with UNION. Columns: emp_name, dept_name. Order by dept_name, emp_name
SELECT e.emp_name, d.dept_name
FROM employees e 
LEFT JOIN departments d 
ON e.dept_id = d.dept_id
UNION
SELECT e.emp_name, d.dept_name
FROM employees e 
RIGHT JOIN department d 
ON e.dept_id = d.dept_id
ORDER BY dept_name, emp_name;

-- Show emp_name and salary of the employees who earn more than the average salary of all employees. Highest salary first
SELECT emp_name, salary FROM employees 
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;

-- Show the customer_name of customers who have ordered the product 'Monitor' in any order. Use IN with subqueries. Alphabetical order, no duplicates.
SELECT DISTINCT customer_name
FROM customer
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE order_id IN (
        SELECT order_id
        FROM order_items
        WHERE product_id IN (
            SELECT product_id
            FROM products
            WHERE product_name = 'Monitor'
        )
    )
)
ORDER BY customer_name ASC;

-- Show emp_name, dept_id and salary of employees who earn more than the average salary of their own department (correlated subquery). Order by emp_id
SELECT e.emp_name, e.dept_id, e.salary
FROM employees e 
WHERE e.salary > (
    SELECT AVG(salary)
    FROM employees e2
    WHERE e.dept_id = e1.dept_id
)
ORDER BY emp_id;

-- Make one list of all cities where ShopSmart has either an employee or a customer. Each city must appear only once, in alphabetical order. Column name: city.
SELECT city FROM employees
UNION
SELECT city FROM customers
ORDER BY city ASC;

-- (a) Customers who ordered BOTH a Keyboard AND a Mouse
SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT O.customer_id
    FROM orders O
    JOIN order_items oi 
    ON o.order_id = oi.order_id
    JOIN products p 
    ON oi.product_id = p.product_id
    WHERE p.product_name = 'Keyboard'
)
AND customer_id IN (
    SELECT o.customer_id
    FROM orders O
    JOIN orders_items oi 
    ON o.order_id = oi.order_id
    JOIN products p 
    ON p.product_id = oi.product_id
    WHERE p.product_name = 'Mouse'
);
-- (b) Customers who ordered a Monitor BUT NOT a Webcam
SELECT customer_name 
FROM customers
WHERE customer_id IN (
    SELECT o.customer_id
    FROM orders o 
    JOIN order_items oi
    ON o.order_id = oi.order_id
    JOIN products p 
    ON p.product_id = oi.product_id
    WHERE p.product_name = 'Monitor'
)
AND customer_id NOT IN(
    SELECT o.customer_id
    FROM orders O
    JOIN order_items oi
    ON o.order_id = oi.order_id
    JOIN products p 
    ON p.product_id = oi.product_id
    WHERE p.product_name = 'Webcam'
);

-- A data analyst joins ShopSmart. Create the user 'analyst'@'localhost' with the password 'Analyst#123' (use CREATE USER IF NOT EXISTS). Give this user the SELECT privilege on the table products and, only on the column price of products, the UPDATE privilege.
CREATE USER IF NOT EXISTS 'analyst'@'localhost' IDENTIFIED BY 'Analyst#123';
GRANT SELECT ON products TO 'analyst'@'localhost';
GRANT UPDATE (price) ON products TO 'analyst'@'localhost';

-- The Delhi office manager may see only employees living in Delhi, and not their salary. Create a view v_delhi_staff with emp_id, emp_name and dept_id of employees whose city is 'Delhi'. Then select all rows of the view ordered by emp_id
CREATE VIEW v_delhi_staff AS
SELECT emp_id, emp_name, dept_id
FROM employees
WHERE city = 'Delhi';

SELECT * FROM v_delhi_staff
ORDER BY emp_id;

-- Create a view v_dept_payroll with dept_name, emp_count (number of employees) and total_salary (sum of salaries) for every department that has at least one employee. Then show the departments whose total_salary is more than 100000, highest first.
CREATE VIEW v_dept_payroll AS 
SELECT 
      d.dept_name,
      COUNT(e.emp_id) AS emp_count,
      SUM(e.salary) AS total_salary
FROM department d 
JOIN employees e ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name;
SELECT * FROM
v_dept_payroll
WHERE total_salary > 100000
ORDER BY total_salary DESC;

-- Create a view v_sales_staff with emp_id, emp_name, salary and dept_id of the Sales department (dept_id 10) WITH CHECK OPTION. Through the view, increase the salary of employee 102 by 2000. Then show the salaries of the Sales employees from the base table employees (emp_id, salary, ordered by emp_id)
CREATE VIEW v_sales_staff AS
SELECT emp_id, emp_name, salary, dept_id
FROM employees
WHERE dept_id = 10;
WITH CHECK OPTION;

UPDATE v_sales_staff
SET salary = salary + 2000
WHERE emp_id = 102;

SELECT emp_id , salary
FROM employees
WHERE dept_id = 10
ORDER BY emp_id;

-- customer_phone_raw keeps up to three phone numbers in the columns phone1, phone2, phone3 (a repeating group; NULL means no number). Create customer_phone(customer_id, phone) with the COMPOSITE PRIMARY KEY (customer_id, phone) and fill it so that every phone number is one row. Do not insert NULL numbers.
CREATE TABLE customer_phone(
    customer_id INT,
    phone VARCHAR(15),
    PRIMARY KEY(customer_id, phone)
);
INSERT INTO customer_phone(customer_id, phone)
SELECT customer_id, phone1
FROM customer_phone_raw
WHERE phone1 IS NOT NULL
UNION ALL
SELECT customer_id, phone2
FROM customer_phone_raw
WHERE phon2 IS NOT NULL
UNION ALL
SELECT customer_id, phone3
FROM customer_phone_raw
WHERE phone3 IS NOT NULL;

-- project_assign_flat has the composite key (emp_id, project_id). Dependencies: (emp_id, project_id) -> hours; emp_id -> emp_name; project_id -> project_title. The last two are partial dependencies. Decompose to 2NF into: emp_n(emp_id PRIMARY KEY, emp_name), project_n(project_id PRIMARY KEY, project_title) and assignment(emp_id, project_id, hours) with COMPOSITE PRIMARY KEY (emp_id, project_id) and two foreign keys. Fill them with INSERT... SELECT
CREATE TABLE emp_n(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(40)
);
CREATE TABLE project_n(
    project_id INT PRIMARY KEY,
    project_title VARCHAR(50)
);
CREATE TABLE assignment(
    emp_id INT,
    project_id INT,
    hours INT,
    PRIMARY KEY(emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES emp_n(emp_id),
    FOREIGN KEY (project_id) REFERENCES project_n(project_id)
);

INSERT INTO emp_n (emp_id, emp_name)
SELECT DISTINCT emp_id, emp_name
FROM project_assign_flat;
INSERT INTO project_n (project_id, project_title)
SELECT DISTINCT project_id, project_title
FROM project_assign_flat;
INSERT INTO assignment(emp_id, project_id, hours)
SELECT DISTINCT emp_id, project_id, hours
FROM project_assign_flat;

-- emp_dept_flat has the key emp_id. Dependencies: emp_id -> emp_name, dept_id and dept_id -> dept_name, dept_location (transitive). Decompose into 3NF: dept_n(dept_id PRIMARY KEY, dept_name, dept_location) and emp_n3(emp_id PRIMARY KEY, emp_name, dept_id) with a foreign key. Fill both with INSERT... SELECT.
CREATE TABLE dept_n (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30),
    dept_location VARCHAR(30)
);
CREATE TABLE emp_n3(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(40),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES dept_n(dept_id)
);
INSERT INTO dept_n(dept_id, dept_name, dept_location)
SELECT DISTINCT dept_id, dept_name, dept_location
FROM emp_dept_flat;
INSERT INTO emp_n3 (emp_id, emp_name, dept_id)
SELECT DISTINCT emp_id, emp_name, dept_id
FROM emp_dept_flat;

-- Create a stored procedure sp_company_summary() without parameters. It must return ONE row with the number of employees (employees_cnt), customers (customers_cnt) and products (products_cnt). Call it.
DELIMITER $$
CREATE PROCEDURE sp_company_summary()
BEGIN
     SELECT
           (SELECT COUNT(*) FROM employees) AS emp_count,
           (SELECT COUNT(*) FROM Customers) AS cust_count,
           (SELECT COUNT(*) FROM product) AS prd_count;
END $$
DELIMITER ;
CALL sp_company_summary();

-- Create sp_price_with_gst(IN p_product INT). Use local variables v_name VARCHAR(30), v_price DECIMAL(10,2), v_gst DECIMAL(10,2) and v_total DECIMAL(10,2). Read the name and price of the product with SELECT INTO, calculate GST at 18 percent of the price and the total price, and display product_name, price, gst and total_price in one row.
DELIMITER $$
CREATE PROCEDURE sp_price_with_gst(IN p_product INT)
BEGIN
     DECLARE v_name VARCHAR(30),
     DECLARE v_price DECIMAL(10, 2),
     DECLARE v_gst DECIMAL(10, 2),
     DECLARE v_total DECIMAL(10, 2);

     SELECT product_name, price
     INTO v_name, v_price
     FROM product
     WHERE product_id = p_product;

     SET v_gst = ROUND(v_price * 0.18, 2);
     SET v_total = v_price + v_gst;

     SELECT 
        v_name AS product_name,
        v_price AS price,
        v_gst AS gst,
        v_total AS total_price;
END $$
DELIMITER ;

-- Create the procedure sp_scope_demo(). In the outer BEGIN ... END declare x INT DEFAULT 10. Inside it open an inner BEGIN ... END block that declares its own x INT DEFAULT 20 and stores that x in the session variable @inner_x. After the inner block ends, store x in @outer_x. Call the procedure and show both session variables.
DELIMITER $$
CREATE PROCEDURE sp_scope_demo()
BEGIN
     DECLARE x INT DEFAULT 10;
     BEGIN
          DECLARE x INT DEFAULT 20;
          SET @inner_x = x;
     END;
     SET @outer_x = x;
END $$
DELIMITER ;

-- Create a stored procedure sp_employee_band(IN p_emp_id INT, OUT p_band VARCHAR(20)) using an IF ... ELSEIF ... ELSE statement to classify an employee's salary:
-- >= 70000 → 'Senior'
-- >= 40000 → 'Mid'
-- Otherwise → 'Junior'
-- Call the procedure for an employee (e.g., emp_id = 101) and display the value of the OUT parameter using a session variable.
DELIMITER $$
CREATE PROCEDURE sp_employee_band (IN p_emp_id INT, OUT p_band VARCHAR(20))
BEGIN
     DECLARE v_salary DECIMAL(10, 2);

     SELECT salary
     INTO v_salary
     FROM employees
     WHERE emp_id = p_emp_id;

     IF v_salary >= 70000 THEN
       SET p_band = 'Senior';
     ELSEIF v_salary >= 40000 THEN
       SET p_band ='Mid';
    ELSE
       SET p_band = 'Junior';
    END IF;
END $$
DELIMITER ;

-- Create a stored procedure sp_countdown(IN p_n INT) using a WHILE loop to calculate the sum of numbers from 1 to p_n (inclusive), or return the sum as a result set. For example, if p_n = 5, it should compute $1 + 2 + 3 + 4 + 5 = 15$.
DELIMITER $$
CREATE PROCEDURE sp_num_countdown(IN p_n INT)
BEGIN 
     DECLARE v_i INT DEFAULT 1;
     DECLARE v_sum INT DEFAULT 0;

     WHILE v_i <= p_no Do
        SET v_sum = v_sum + v_i;
        SET v_i = v_i + 1;
    END WHILE;

    SELECT p_n AS n, v_sum AS total_sum;
END $$
DELIMITER ;

-- Create a stored procedure sp_sum_repeat(IN p_n INT) using a REPEAT ... UNTIL loop to calculate the sum of numbers from 1 to p_n (inclusive). For example, if p_n = 5, it should compute $1 + 2 + 3 + 4 + 5 = 15$.
DELIMITER $$
CREATE PROCEDURE sp_sum_repeat(IN p_n INT)
BEGIN
     DECLARE v_i INT DEFAULT 1;
     DECLARE v_sum INT DEFAULT 0;

     REPEAT
           SET v_sum = v_sum + v_i;
           SET v_i = v_i + 1;
     UNTIL v_i > p_n
     END REPEAT;

     SELECT p_n AS n, v_sum AS total_sum;
END $$
DELIMITER ;

-- Create a stored procedure sp_sum_even_loop(IN p_n INT) using a LOOP ... END LOOP statement with ITERATE and LEAVE to calculate the sum of even numbers from 1 to p_n (inclusive). For example, if p_n = 10, it should compute $2 + 4 + 6 + 8 + 10 = 30$.
DELIMITER $$
CREATE PROCEDURE sp_sum_even_loop(IN p_n INT)
BEGIN
     DECLARE v_i INT DEFAULT 0;
     DECLARE v_sum INT DEFAULT 0;

     even_loop : LOOP
          SET v_i = v_i + 1;
          IF v_i > p_n THEN
             LEAVE even_loop;
          END IF;

          IF v_i % 2 <> 0 THEN
             ITERATE even_loop;
          END IF;

          SET v_sum = v_sum + v_i;
     END LOOP even_loop;

     SELECT p_n AS n, v_sum AS even_sum;
END $$
DELIMITER ;


