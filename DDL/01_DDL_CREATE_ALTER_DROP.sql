
/*
=========================================================
                 SQL - DDL COMMANDS
             CREATE, ALTER AND DROP
=========================================================

TOPIC: Data Definition Language (DDL)

1. WHAT IS DDL?
----------------
DDL stands for Data Definition Language.

- DDL is used to define database structure.
- It creates, modifies and deletes database objects.
- It works with tables, databases, indexes, etc.
- DDL generally performs implicit commits in MySQL.

IMPORTANT DDL COMMANDS:
1. CREATE  - Creates database objects.
2. ALTER   - Modifies existing database structure.
3. DROP    - Permanently deletes database objects.

=========================================================
                    1. CREATE COMMAND
=========================================================

DEFINITION:
------------
CREATE command is used to create new database objects
such as databases, tables, indexes and views.

SYNTAX:
-------
CREATE DATABASE database_name;

EXAMPLE 1: CREATE DATABASE
---------------------------

CREATE DATABASE college;

EXAMPLE 2: CREATE DATABASE IF NOT EXISTS
-----------------------------------------

Prevents an error if the database already exists.

CREATE DATABASE IF NOT EXISTS college;

EXAMPLE 3: SELECT DATABASE
---------------------------

USE college;

EXAMPLE 4: CREATE TABLE
-----------------------

CREATE TABLE students (
    student_id INT,
    name VARCHAR(50),
    age INT,
    email VARCHAR(100),
    marks DECIMAL(5,2)
);

EXPLANATION:
- INT           : Stores integer values.
- VARCHAR(50)   : Stores variable-length strings.
- DECIMAL(5,2)  : Stores decimal values.
- student_id    : Column name.

EXAMPLE 5: CREATE TABLE WITH CONSTRAINTS
-----------------------------------------

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK(age >= 18),
    salary DECIMAL(10,2) DEFAULT 20000
);

EXPLANATION:
- PRIMARY KEY : Uniquely identifies each record.
- NOT NULL    : Does not allow NULL values.
- UNIQUE      : Prevents duplicate values.
- CHECK       : Checks a specified condition.
- DEFAULT     : Assigns a default value.

EXAMPLE 6: CREATE TABLE WITH AUTO_INCREMENT
--------------------------------------------

CREATE TABLE departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

EXPLANATION:
AUTO_INCREMENT automatically generates a new
numeric value whenever a record is inserted.

EXAMPLE 7: CREATE TABLE USING FOREIGN KEY
-------------------------------------------

CREATE TABLE student_details (
    id INT PRIMARY KEY,
    student_name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id)
    REFERENCES departments(dept_id)
);

EXPLANATION:
FOREIGN KEY creates a relationship between two tables.

EXAMPLE 8: CREATE TABLE USING IF NOT EXISTS
---------------------------------------------

CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

EXPLANATION:
Creates the table only if it does not already exist.

EXAMPLE 9: CREATE TABLE USING LIKE
-----------------------------------

CREATE TABLE employees_backup LIKE employees;

EXPLANATION:
Creates a new table with the same column structure
and indexes as the existing table.
It does not copy the records.

EXAMPLE 10: CREATE TABLE AS SELECT
-----------------------------------

CREATE TABLE high_salary_employees AS
SELECT * FROM employees
WHERE salary > 50000;

EXPLANATION:
Creates a new table using the result of a SELECT query.
It copies the selected data, but not all original
table constraints and indexes.

=========================================================
                    2. ALTER COMMAND
=========================================================

DEFINITION:
------------
ALTER command is used to modify the structure of
an already existing database object.

IMPORTANT ALTER OPERATIONS:
1. ADD
2. MODIFY
3. CHANGE
4. RENAME COLUMN
5. DROP COLUMN
6. RENAME TABLE
7. ADD CONSTRAINT

EXAMPLE 1: ADD A NEW COLUMN
----------------------------

ALTER TABLE students
ADD phone VARCHAR(15);

EXPLANATION:
Adds a new column named phone to the students table.

EXAMPLE 2: ADD MULTIPLE COLUMNS
--------------------------------

ALTER TABLE students
ADD city VARCHAR(50),
ADD gender VARCHAR(10);

EXPLANATION:
Adds multiple columns in one ALTER statement.

EXAMPLE 3: MODIFY COLUMN
-------------------------

ALTER TABLE students
MODIFY name VARCHAR(100);

EXPLANATION:
Changes the datatype or size of an existing column.

EXAMPLE 4: CHANGE COLUMN NAME AND DATATYPE
--------------------------------------------

ALTER TABLE students
CHANGE name student_name VARCHAR(100);

EXPLANATION:
CHANGE is used to rename a column and modify its datatype.

EXAMPLE 5: RENAME COLUMN
-------------------------

ALTER TABLE students
RENAME COLUMN student_name TO full_name;

EXPLANATION:
Renames an existing column without changing its datatype.

EXAMPLE 6: DROP COLUMN
-----------------------

ALTER TABLE students
DROP COLUMN phone;

EXPLANATION:
Permanently removes a column from the table.

EXAMPLE 7: ADD DEFAULT CONSTRAINT
-----------------------------------

ALTER TABLE students
ALTER age SET DEFAULT 18;

EXPLANATION:
Sets 18 as the default value of the age column.

EXAMPLE 8: DROP DEFAULT
------------------------

ALTER TABLE students
ALTER age DROP DEFAULT;

EXPLANATION:
Removes the default value assigned to a column.

EXAMPLE 9: ADD PRIMARY KEY
----------------------------

ALTER TABLE students
ADD PRIMARY KEY(student_id);

EXPLANATION:
Adds a primary key constraint to an existing table.
The column must contain unique, non-NULL values.

EXAMPLE 10: DROP PRIMARY KEY
------------------------------

ALTER TABLE students
DROP PRIMARY KEY;

EXPLANATION:
Removes the primary key constraint.

EXAMPLE 11: ADD UNIQUE CONSTRAINT
-----------------------------------

ALTER TABLE students
ADD CONSTRAINT unique_email UNIQUE(email);

EXPLANATION:
Prevents duplicate email values.

EXAMPLE 12: DROP UNIQUE CONSTRAINT
------------------------------------

ALTER TABLE students
DROP INDEX unique_email;

EXPLANATION:
Removes the UNIQUE constraint using its index name.

EXAMPLE 13: ADD FOREIGN KEY
----------------------------

ALTER TABLE students
ADD CONSTRAINT fk_department
FOREIGN KEY (dept_id)
REFERENCES departments(dept_id);

EXPLANATION:
Creates a foreign key relationship.

EXAMPLE 14: DROP FOREIGN KEY
------------------------------

ALTER TABLE students
DROP FOREIGN KEY fk_department;

EXPLANATION:
Removes an existing foreign key constraint.

EXAMPLE 15: RENAME TABLE
-------------------------

ALTER TABLE students
RENAME TO college_students;

EXPLANATION:
Changes the name of an existing table.

ALTERNATIVE SYNTAX:

RENAME TABLE college_students TO students;

=========================================================
                     3. DROP COMMAND
=========================================================

DEFINITION:
------------
DROP command is used to permanently delete database
objects such as databases, tables and views.

IMPORTANT:
DROP deletes the structure as well as the data.

EXAMPLE 1: DROP TABLE
----------------------

DROP TABLE students;

EXPLANATION:
Permanently deletes the students table and its records.

EXAMPLE 2: DROP TABLE IF EXISTS
--------------------------------

DROP TABLE IF EXISTS students;

EXPLANATION:
Prevents an error if the table does not exist.

EXAMPLE 3: DROP DATABASE
-------------------------

DROP DATABASE college;

EXPLANATION:
Permanently deletes the entire college database,
including its tables and other database objects.

EXAMPLE 4: DROP DATABASE IF EXISTS
------------------------------------

DROP DATABASE IF EXISTS college;

EXPLANATION:
Deletes the database only if it exists.

EXAMPLE 5: DROP VIEW
---------------------

DROP VIEW IF EXISTS student_view;

EXPLANATION:
Deletes an existing view.

=========================================================
             4. IMPORTANT EXAM DIFFERENCES
=========================================================

1. CREATE vs ALTER
-------------------
CREATE:
Creates a completely new database object.

ALTER:
Modifies the structure of an existing object.

2. ALTER vs DROP
-----------------
ALTER:
Changes the structure of an existing object.

DROP:
Permanently deletes the database object.

3. DROP vs DELETE
------------------
DROP:
- DDL command.
- Deletes the entire table structure.
- Deletes all records.
- Table no longer exists.

DELETE:
- DML command.
- Deletes selected or all records.
- Table structure remains.
- Supports WHERE condition.

4. DROP vs TRUNCATE
--------------------
DROP:
- Removes table structure and data.
- Table no longer exists.

TRUNCATE:
- Removes all records.
- Keeps the table structure.
- Does not support WHERE condition.

5. DELETE vs TRUNCATE
----------------------
DELETE:
- DML command.
- Supports WHERE.
- Deletes selected records.
- Can be rolled back when used in a transaction
  before commit.

TRUNCATE:
- DDL command in MySQL.
- Deletes all records.
- Does not support WHERE.
- Causes an implicit commit in MySQL.

=========================================================
                 5. IMPORTANT INTERVIEW POINTS
=========================================================

Q1. What is DDL?
ANS: DDL stands for Data Definition Language. It is
used to define and modify database structures.

Q2. Name three important DDL commands.
ANS: CREATE, ALTER and DROP.

Q3. Which command creates a table?
ANS: CREATE TABLE.

Q4. Which command modifies an existing table?
ANS: ALTER TABLE.

Q5. Which command permanently deletes a table?
ANS: DROP TABLE.

Q6. Can ALTER add multiple columns?
ANS: Yes, multiple ADD clauses can be used.

Q7. Difference between MODIFY and CHANGE?
ANS:
MODIFY changes column datatype or properties.
CHANGE can change both column name and datatype.

Q8. Does DROP TABLE delete table records?
ANS: Yes, it deletes both structure and records.

Q9. Can we use WHERE with DROP?
ANS: No, DROP does not support WHERE.

Q10. What is AUTO_INCREMENT?
ANS: It automatically generates sequential numeric
values for a column.

Q11. What does IF EXISTS do?
ANS: Prevents an error when the specified object
does not exist.

Q12. What does IF NOT EXISTS do?
ANS: Prevents an error when the specified object
already exists.

Q13. Does CREATE TABLE AS SELECT copy constraints?
ANS: Not all original constraints and indexes are copied.

Q14. Is DROP a DDL or DML command?
ANS: DROP is a DDL command.

Q15. Does MySQL automatically commit DDL statements?
ANS: Yes, MySQL DDL statements generally cause
implicit commits.

=========================================================
                    6. QUICK REVISION
=========================================================

CREATE  -> Creates new database objects.
ALTER   -> Modifies existing database structures.
DROP    -> Deletes database objects permanently.

ADD     -> Adds a new column.
MODIFY  -> Changes datatype or column properties.
CHANGE  -> Renames column and changes its definition.
RENAME  -> Changes table or column name.
DROP COLUMN -> Removes a column.
PRIMARY KEY -> Uniquely identifies each record.
FOREIGN KEY -> Establishes a relationship between tables.
UNIQUE  -> Prevents duplicate values.
NOT NULL -> Prevents NULL values.
DEFAULT -> Provides a default value.
CHECK   -> Enforces a condition.

=========================================================
                  END OF DDL NOTES
=========================================================
*/
