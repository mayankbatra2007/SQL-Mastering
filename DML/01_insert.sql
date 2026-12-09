-- INSERT COMMAND
-- Used to insert new records into an existing table.

-- SYNTAX:
-- INSERT INTO table_name
-- VALUES (value1, value2, value3, ...);

-- EXAMPLE:
-- Insert a new student into the Student table.

INSERT INTO Student
VALUES (101, 'Rahul', 20, 'Delhi');

-- NOTE:
-- Values must be provided in the same order as
-- the columns were defined in the table.

-- We can specify column names while inserting records.
-- This is useful when we do not want to insert values
-- into every column.

-- SYNTAX:
-- INSERT INTO table_name (column1, column2, ...)
-- VALUES (value1, value2, ...);

-- EXAMPLE:
-- Insert only student_id, name and city.

INSERT INTO Student (student_id, name, city)
VALUES (102, 'Aman', 'Chandigarh');

-- NOTE:
-- The age column will receive its DEFAULT value
-- if defined, otherwise NULL if allowed.


-- Multiple records can be inserted using a single
-- INSERT statement.
-- This reduces the number of SQL queries.

-- SYNTAX:
-- INSERT INTO table_name
-- VALUES
-- (value1, value2, ...),
-- (value1, value2, ...);

-- EXAMPLE:

INSERT INTO Student
VALUES
(103, 'Priya', 21, 'Mumbai'),
(104, 'Karan', 22, 'Pune'),
(105, 'Neha', 20, 'Delhi');


-- INSERT INTO SELECT
-- Used to copy data from one table into another table.
-- Data is selected from the source table and inserted
-- into the destination table.

-- SYNTAX:
-- INSERT INTO destination_table (column1, column2)
-- SELECT column1, column2
-- FROM source_table
-- WHERE condition;

-- EXAMPLE:

INSERT INTO Student_Backup (student_id, name)
SELECT student_id, name
FROM Student
WHERE city = 'Delhi';

-- NOTE:
-- The number and compatible data types of selected
-- columns must match the destination columns.


-- DEFAULT
-- Used to insert the default value defined for a column.

-- EXAMPLE:

INSERT INTO Student (student_id, name, age, city)
VALUES (106, 'Rohit', DEFAULT, 'Jaipur');

-- NOTE:
-- DEFAULT inserts the predefined default value.
-- If no default is defined, the result depends on
-- the column definition and database constraints.