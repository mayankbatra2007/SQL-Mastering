-- DROP – 10 Questions

-- Q41. Delete the email column from StudentDetails.
ALTER TABLE StudentDetails
DROP COLUMN email;

-- Q42. Delete the DOB column from StudentDetails.
ALTER TABLE StudentDetails
DROP COLUMN DOB;

-- Q43. Delete the complete StudentDetails table.
DROP TABLE StudentDetails;

-- Q44. Delete the StudentDetails table only if it exists.
DROP TABLE IF EXISTS StudentDetails;

-- Q45. Delete the complete Company database.

DROP DATABASE Company;


-- Q46. Delete the College database only if it exists.
DROP DATABASE IF EXISTS College;


-- Q47. Delete the EmployeeBackup table.
DROP TABLE EmployeeBackup;


-- Q48. Delete multiple columns gender and phone_number
-- from a table named Student.
ALTER TABLE Student
DROP COLUMN gender,
DROP COLUMN phone_number;


-- Q49. Delete all tables' data and structure from a table
-- named Orders.
DROP TABLE Orders;


-- Q50. Delete the complete database named PracticeDB
-- and all its tables.
DROP DATABASE IF EXISTS PracticeDB;