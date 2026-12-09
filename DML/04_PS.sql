CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    city VARCHAR(30),
    marks DECIMAL(5,2),
    dept_id INT
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    department VARCHAR(30),
    city VARCHAR(30),
    experience INT
);

INSERT INTO Student VALUES
(101, 'Rahul', 20, 'Delhi', 85, 10),
(102, 'Aman', 21, 'Mumbai', 78, 20),
(103, 'Priya', 19, 'Delhi', 92, 10),
(104, 'Neha', 22, 'Pune', 67, 30),
(105, 'Karan', 20, 'Chandigarh', 88, 20),
(106, 'Simran', 21, 'Mumbai', 73, 10),
(107, 'Rohit', 23, 'Jaipur', 95, 30),
(108, 'Anjali', 20, 'Delhi', 81, 20),
(109, 'Vikas', 22, 'Pune', 59, 10),
(110, 'Meena', 19, 'Chandigarh', 90, 30);

INSERT INTO Employee VALUES
(1, 'Amit', 45000, 'IT', 'Delhi', 3),
(2, 'Rohit', 60000, 'HR', 'Mumbai', 5),
(3, 'Priya', 75000, 'IT', 'Pune', 7),
(4, 'Neha', 35000, 'Sales', 'Delhi', 2),
(5, 'Karan', 55000, 'HR', 'Chandigarh', 4),
(6, 'Simran', 80000, 'IT', 'Mumbai', 8),
(7, 'Vikas', 30000, 'Sales', 'Pune', 1),
(8, 'Anjali', 65000, 'Finance', 'Delhi', 6),
(9, 'Rahul', 40000, 'Finance', 'Jaipur', 3),
(10, 'Meena', 90000, 'IT', 'Chandigarh', 10);
