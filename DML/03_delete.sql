-- DELETE COMMAND
-- Used to remove records from an existing table.

-- SYNTAX:
-- DELETE FROM table_name
-- WHERE condition;

-- EXAMPLE:
-- Delete student whose ID is 101.

DELETE FROM Student
WHERE student_id = 101;

-- NOTE:
-- Only the record satisfying the condition is deleted.


-- DELETE can remove multiple records based on a condition.

-- EXAMPLE:
-- Delete all students belonging to Delhi.

DELETE FROM Student
WHERE city = 'Delhi';

-- NOTE:
-- All rows satisfying the condition will be deleted.


-- DELETE without WHERE
-- Removes ALL records from the table.
-- The table structure remains unchanged.

-- EXAMPLE:

DELETE FROM Student;

-- IMPORTANT:
-- All rows will be deleted.
-- Table structure, columns and constraints remain.

-- LIMIT restricts the number of records deleted.
-- This syntax is supported by MySQL.

-- EXAMPLE:
-- Delete only 2 records from Student table.

DELETE FROM Student
LIMIT 2;

-- NOTE:
-- Without ORDER BY, the specific rows deleted
-- are not guaranteed.


-- A subquery can be used to delete records
-- based on information from another table.

-- EXAMPLE:
-- Delete students whose department ID is 10.

DELETE FROM Student
WHERE dept_id IN (
    SELECT dept_id
    FROM Department
    WHERE dept_name = 'CSE'
);

-- NOTE:
-- The subquery identifies the department IDs.
-- The outer DELETE removes matching student records.