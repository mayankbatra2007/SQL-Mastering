-- Q1. Insert a new student with ID 111, name 'Arjun',
-- age 21, city 'Delhi', marks 86 and dept_id 10.
INSERT INTO Student
VALUES
(111, 'Arjun', 21, 'Delhi', 86, 10);

-- Q2. Insert a student using specific column names.
-- Insert ID 112, name 'Pooja' and city 'Mumbai'.
INSERT INTO Student
(student_id, name, city)
VALUES
(112, 'Pooja', 'Mumbai');

-- Q3. Insert three student records using a single query.
INSERT INTO Student
VALUES
(113, 'Deepak', 22, 'Pune', 75, 20),
(114, 'Isha', 20, 'Delhi', 89, 10),
(115, 'Varun', 21, 'Jaipur', 82, 30);

-- Q4. Insert a new employee with ID 11,
-- name 'Sahil', salary 50000, department 'IT',
-- city 'Delhi' and experience 4 years.
INSERT INTO Employee
VALUES
(11, 'Sahil', 50000, 'IT', 'Delhi', 4);

-- Q5. Insert an employee by specifying only
-- emp_id, emp_name and salary.
INSERT INTO Employee
(emp_id, emp_name, salary)
VALUES
(12, 'Manish', 42000);

-- Q6. Insert a new student with NULL marks.
INSERT INTO Student
VALUES
VALUES (116, 'Riya', 20, 'Mumbai', NULL, 10);

-- Q7. Insert a student using DEFAULT for marks.
-- Assume marks column has a DEFAULT value of 0.

-- First, define the default value.
ALTER TABLE Student
MODIFY marks DECIMAL(10, 2) DEFAULT 0;

INSERT INTO Student
VALUES (117, 'Nitin', 21, 'Pune', DEFAULT, 20);

-- Q8. Insert records into Student_Backup
-- by selecting students whose marks are above 80.
CREATE TABLE StudentBackup(
    student_id INT,
    name VARCHAR(50),
    marks DECIMAL(5, 2)
);

INSERT INTO StudentBackup (student_id, name, marks)
SELECT student_id, name, marks
FROM Student
WHERE marks > 80;

-- Q9. Insert a student with the current date.
-- First, add an admission_date column.
ALTER TABLE Student
ADD admission_date DATE;

INSERT INTO Student
(student_id, name, age, city, marks, dept_id, admission_date)
VALUES
(118, 'Ankit', 20, 'Delhi', 80, 10, CURDATE());

-- Q10. Copy all records from Student into Student_Backup.
-- Only copy student_id, name and marks.

INSERT INTO Student_Backup (student_id, name, marks)
SELECT student_id, name, marks
FROM Student;

-- Q11. Insert a student using a calculated value.
-- Store 50 + 35 as marks.

INSERT INTO Student
(student_id, name, age, city, marks, dept_id)
VALUES
(119, 'Mohit', 21, 'Jaipur', 50 + 35, 20);

-- Q12. Insert data into a table using SELECT
-- with a condition on city.

INSERT INTO Student_Backup (student_id, name, marks)
SELECT student_id, name, marks
FROM Student
WHERE city = 'Delhi';