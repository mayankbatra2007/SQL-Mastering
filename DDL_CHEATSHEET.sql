-- Database
CREATE DATABASE db_name;
USE db_name;

-- Table with common constraints
CREATE TABLE Students (
    roll_no INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender ENUM('M', 'F', 'O'),
    marks DECIMAL(5,2) DEFAULT 0.00 CHECK (marks BETWEEN 0 AND 100),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- Copy structure + data
CREATE TABLE Backup AS SELECT * FROM Students;

-- Copy structure only (empty table)
CREATE TABLE EmptyCopy LIKE Students;

-- Safe create
CREATE TABLE IF NOT EXISTS Logs (id INT PRIMARY KEY, msg VARCHAR(100));

-- Temporary session table
CREATE TEMPORARY TABLE TempCart (item_id INT, qty INT);

-- Add column (end, after another column, or first)
ALTER TABLE Students ADD phone VARCHAR(15);
ALTER TABLE Students ADD age INT AFTER name;
ALTER TABLE Students ADD adm_id INT FIRST;

-- Change data type / size / NOT NULL
ALTER TABLE Students MODIFY name VARCHAR(100) NOT NULL;
-- SQL Server: ALTER TABLE Students ALTER COLUMN name VARCHAR(100);

-- Rename a column (MySQL requires repeating the data type with CHANGE)
ALTER TABLE Students CHANGE phone mobile_no VARCHAR(15);
-- Modern MySQL 8+ / Oracle / Postgres:
ALTER TABLE Students RENAME COLUMN phone TO mobile_no;

-- Delete a column
ALTER TABLE Students DROP COLUMN age;

-- Default values
ALTER TABLE Students ALTER status SET DEFAULT 'Active';
ALTER TABLE Students ALTER status DROP DEFAULT;

-- Reset AUTO_INCREMENT
ALTER TABLE Students AUTO_INCREMENT = 1001;

-- Rename table
RENAME TABLE Students TO Learners;

-- Empty all rows, keep structure & reset AUTO_INCREMENT
TRUNCATE TABLE Learners;

-- Permanently delete object (structure + data)
DROP TABLE IF EXISTS Learners;
DROP DATABASE IF EXISTS db_name;

-- Normal & Unique Index
CREATE INDEX idx_name ON Students(name);
CREATE UNIQUE INDEX idx_email ON Students(email);
DROP INDEX idx_name ON Students;        -- Oracle/Postgres: DROP INDEX idx_name;

-- View (create, update, with check option, drop)
CREATE OR REPLACE VIEW HighScorers AS
SELECT roll_no, name, marks FROM Students WHERE marks >= 85
WITH CHECK OPTION;

DROP VIEW IF EXISTS HighScorers;
