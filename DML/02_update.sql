-- UPDATE COMMAND
-- Used to modify existing records in a table.

-- SYNTAX:
-- UPDATE table_name
-- SET column_name = new_value
-- WHERE condition;

-- EXAMPLE:
-- Change the city of student whose ID is 101.

UPDATE Student
SET city = 'Chandigarh'
WHERE student_id = 101;

-- NOTE:
-- WHERE identifies which records should be updated.


-- We can update multiple columns using a single UPDATE query.

-- SYNTAX:
-- UPDATE table_name
-- SET column1 = value1,
--     column2 = value2
-- WHERE condition;

-- EXAMPLE:

UPDATE Student
SET age = 22,
    city = 'Mumbai'
WHERE student_id = 102;



-- UPDATE can modify multiple rows if they satisfy
-- the WHERE condition.

-- EXAMPLE:
-- Change the city of all students living in Delhi.

UPDATE Student
SET city = 'New Delhi'
WHERE city = 'Delhi';

-- NOTE:
-- Every record satisfying the condition will be updated.


-- UPDATE without WHERE
-- When WHERE is omitted, all rows of the table are updated.

-- EXAMPLE:
-- Increase the age of every student by 1.

UPDATE Student
SET age = age + 1;

-- IMPORTANT:
-- This query updates ALL records in the table.
-- Always check the WHERE condition before executing UPDATE.



-- We can use arithmetic expressions while updating values.

-- EXAMPLE:
-- Increase salary of every employee by 10%.

UPDATE Employee
SET salary = salary * 1.10;

-- EXAMPLE:
-- Increase salary by 5000 for employees earning
-- less than 30000.

UPDATE Employee
SET salary = salary + 5000
WHERE salary < 30000;