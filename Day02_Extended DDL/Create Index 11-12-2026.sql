/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Session 1 Scenario
Topic        : Extended DDL Part A 
Purpose      : CO1 Completion
Author       : Amal Reji
Date         : 11-12-2026
--------------------------------------------------
*/

USE college_db;

-- Command: Create an index on the student_name column.

CREATE INDEX idx_student_name
ON student(student_name);

-- Command: Show all indexes in the student table.

SHOW INDEX FROM student;

-- Command: Insert two courses with the same course_code.

INSERT INTO course (course_name, course_code, course_duration, course_fee)
VALUES
('Computer Science', 'CS101', 3, 25000.00),
('Computer Applications', 'CS101', 2, 20000.00);

-- MySQL does not allow you to insert duplicate course codes into the course table.

-- Command: Create a composite index on department_id and status.

CREATE INDEX idx_dept_status
ON student(department_id, status);
SHOW INDEX FROM student;

-- Command: Drop the index idx_student_name from the student table.

DROP INDEX idx_student_name
ON student;
SHOW INDEX FROM student

-- A PRIMARY KEY uniquely identifies each record in a table. 
-- It does not allow duplicate or NULL values, and only one PRIMARY KEY is allowed per table.

-- A UNIQUE Index prevents duplicate values in a column but allows multiple NULL values in MySQL.
 -- Unlike a PRIMARY KEY, a table can have multiple UNIQUE indexes.