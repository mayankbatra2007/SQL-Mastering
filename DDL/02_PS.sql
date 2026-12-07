-- Q1. Create a database named College.
CREATE DATABASE College;

-- Q2. Create a database named Company only if it does not exist.
CREATE DATABASE IF NOT EXISTS Company;

-- Q3. Display all databases available in MySQL.
SHOW DATABASES;

-- Q4. Select the College database for use.
USE College;

-- Q5. Create a table named Student with:
-- student_id INT
-- name VARCHAR(50)
-- age INT
-- city VARCHAR(30)
CREATE TABLE Student(
    student_id INT,
    name VARCHAR(50),
    city VARCHAR(30)
);

-- Q6. Create an Employee table with employee_id as PRIMARY KEY.
CREATE TABLE Employee(
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10, 2),
    department VARCHAR(30)
);

-- Q7. Create a Department table where department_id is PRIMARY KEY
-- and department_name cannot contain NULL values.
CREATE TABLE Department(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
);

-- Q8. Create a Users table where email must be UNIQUE.
CREATE TABLE Users(
    user_id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE
);

-- Q9. Create a Product table with a DEFAULT price of 100.
CREATE TABLE Product(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10, 2) DEFAULT 100
);

-- Q10. Create an Orders table with AUTO_INCREMENT order_id.
CREATE TABLE Orders(
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(50),
    amount DECIMAL(10, 2)
);

-- Q11. Create a table named Marks with CHECK constraint
-- ensuring marks are between 0 and 100.
CREATE TABLE Marks (
    student_id INT PRIMARY KEY,
    marks INT CHECK(marks BETWEEN 0 AND 100)
);

-- Q12. Create a table named Courses with a PRIMARY KEY
-- and UNIQUE course_name.
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) UNIQUE
);

-- Q13. Create a table named EmployeeDetails with:
-- employee_id as PRIMARY KEY
-- name as NOT NULL
-- salary greater than 0 using CHECK.
CREATE TABLE EmployeeDetails (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) CHECK(salary > 0)
);

-- Q14. Create a StudentInfo table with a FOREIGN KEY
-- referencing Student(student_id).
CREATE TABLE StudentInfo(
    info_id INT PRIMARY KEY,
    student_id INT,
    address VARCHAR(100),
    FOREIGN KEY(student_id)
    REFERENCES Student(student_id)
);

-- Q15. Create a table EmployeeData with a composite PRIMARY KEY
-- using employee_id and department_id.
CREATE TABLE EmployeeData(
    employee_id INT,
    department_id INT,
    salary DECIMAL(10, 2),
    PRIMARY KEY (employee_id, department_id)
);

-- Q16. Create a table named Library with:
-- book_id PRIMARY KEY
-- title NOT NULL
-- price DEFAULT 200
-- quantity CHECK >= 0.
CREATE TABLE Library(
    book_id INT PRIMARY KEY,
    title VARCHAR(20) NOT NULL,
    price DECIMAL(10, 2) DEFAULT 200,
    quantity INT CHECK(quantity >= 0)
);

-- Q17. Create a table named Teacher with AUTO_INCREMENT teacher_id,
-- name NOT NULL and salary DEFAULT 30000.
CREATE TABLE Teacher(
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) DEFAULT 30000
);


-- Q18. Create a table named HighSalaryEmployees
-- using the structure and data of Employee where salary > 50000.
CREATE TABLE HighSalaryEmployees AS
SELECT * FROM Employee
WHERE salary > 50000;

-- Q19. Create a table named EmployeeBackup containing
-- the complete structure and all data of Employee.
CREATE TABLE EmployeeBackUp LIKE Employee;

INSERT INTO EmployeeBackUp
SELECT * FROM Employee;

-- Q20. Create a table named TopStudents using SELECT
-- to store students having age greater than 20.
CREATE TABLE TopStudents AS
SELECT * FROM Student
WHERE age > 20;

-- Important exam concepts:
-- - CREATE DATABASE creates a database.
-- - CREATE TABLE creates a table.
-- - PRIMARY KEY uniquely identifies each row.
-- - FOREIGN KEY maintains referential integrity.
-- - AUTO_INCREMENT automatically generates numeric values.
-- - CREATE TABLE AS SELECT creates a table from query results.
-- - CREATE TABLE LIKE copies the table structure, not its data.