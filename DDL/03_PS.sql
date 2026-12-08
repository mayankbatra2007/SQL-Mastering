-- ALTER – 20 Questions

-- Q21. Add a new column email VARCHAR(100) to Student.
ALTER TABLE Student
ADD email VARCHAR(100);

-- Q22. Add a column phone_number VARCHAR(15)
-- after the name column in Student.
ALTER TABLE Student
ADD phone_number VARCHAR(15) AFTER name;

-- Q23. Add two columns: gender and DOB to Student.
ALTER TABLE Student
ADD gender VARCHAR(10),
ADD DOB DATE;

-- Q24. Modify the name column size from VARCHAR(50)
-- to VARCHAR(100).
ALTER TABLE Student
MODIFY name VARCHAR(100);

-- Q25. Change the salary datatype in Employee
-- from DECIMAL(10,2) to DECIMAL(12,2).
ALTER TABLE Employee
MODIFY salary DECIMAL(12, 2) ;

-- Q26. Rename the column city to location in Student
ALTER TABLE Student
RENAME COLUMN city TO location;

-- Q27. Rename the Student table to StudentDetails.
ALTER TABLE Student
RENAME TO StudentDetails;

-- Q28. Add a PRIMARY KEY to an existing table named
-- TempStudent using student_id.
ALTER TABLE TempStudent
ADD PRIMARY KEY (student_id);

-- Q29. Add a UNIQUE constraint to the email column
-- of StudentDetails.
ALTER TABLE StudentDetails
ADD CONSTRAINT unique_email UNIQUE (email);

-- Q30. Add a NOT NULL constraint to the name column
-- of Employee.
ALTER TABLE Employee
MODIFY name VARCHAR(50) NOT NULL;

-- Q31. Add a CHECK constraint to Employee
-- ensuring salary must be greater than 10000.
ALTER TABLE Employee
ADD CONSTRAINT chk_salary
CHECK (salary > 10000);

-- Q32. Add a DEFAULT value of 'Delhi'
-- to the location column of StudentDetails.
ALTER TABLE StudentDetails
ALTER location SET DEFAULT 'Delhi';

-- Q33. Remove the DEFAULT value from the location column.
ALTER TABLE StudentDetails
ALTER location DROP DEFAULT;

-- Q34. Add a FOREIGN KEY to StudentInfo
-- referencing StudentDetails(student_id).
ALTER TABLE StudentInfo
ADD CONSTRAINT fk_student
FOREIGN KEY (student_id)
REFERENCES StudentDetails(student_id);

-- Q35. Drop the FOREIGN KEY constraint fk_student
-- from StudentInfo.
ALTER TABLE StudentInfo
DROP FOREIGN KEY fk_student;

-- Q36. Drop the UNIQUE constraint unique_email
-- from StudentDetails.
ALTER TABLE StudentDetails
DROP INDEX unique_email;

-- Q37. Drop the PRIMARY KEY from Employee.
ALTER TABLE Employee
DROP PRIMARY KEY;

-- Q38. Change the name of Employee table to Staff
-- and modify department size to VARCHAR(60).
ALTER TABLE Employee
RENAME TO Staff;
ALTER TABLE Staff
MODIFY department VARCHAR(60);

-- Q39. Add an INDEX named idx_salary on the salary
-- column of Staff.
ALTER TABLE Staff
ADD INDEX idx_salary (salary);

-- Q40. Remove the index idx_salary from Staff.
ALTER TABLE Staff
DROP INDEX idx_salary;

-- Important exam concepts:
-- Command	Purpose
-- ADD	Add a column or constraint
-- MODIFY	Change datatype or column definition
-- CHANGE	Rename and modify a column
-- RENAME COLUMN	Rename a column
-- RENAME TO	Rename a table
-- DROP COLUMN	Remove a column
-- ADD CONSTRAINT	Add a constraint
-- DROP PRIMARY KEY	Remove primary key
-- ADD INDEX	Create an index