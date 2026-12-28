/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 1
Topic        : Inserting Records into Tables
Purpose      : Inserting student, training programme and registration details
Author       : Amisha Ann Varghese
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

SELECT DATABASE();

CREATE TABLE IF NOT EXISTS Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration INT
);

CREATE TABLE IF NOT EXISTS Registrations (
    RegistrationID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score DECIMAL(5,2),

    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID)
);

CREATE TABLE IF NOT EXISTS ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);

SHOW TABLES;
DESCRIBE Students;
DESCRIBE TrainingPrograms;
DESCRIBE Registrations;
DESCRIBE ScholarshipStudents;

USE college_db;

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(101, 'Blesson Biju', 'Male', 'MCA', 2, 8.50, 'Kottayam'),
(102, 'Arun Kumar', 'Male', 'BCA', 4, 7.80, 'Idukki'),
(103, 'Anjali Joseph', 'Female', 'MCA', 2, 9.10, 'Ernakulam'),
(104, 'Neha Thomas', 'Female', 'BSc CS', 6, 8.20, 'Kochi'),
(105, 'Rahul Das', 'Male', 'BCA', 4, 7.50, 'Thrissur'),
(106, 'Meera Nair', 'Female', 'MCA', 2, 9.30, 'Kollam'),
(107, 'Vishnu Raj', 'Male', 'BSc CS', 6, 8.00, 'Alappuzha'),
(108, 'Sneha Paul', 'Female', 'BCA', 4, 8.70, 'Kottayam'),
(109, 'Kevin Mathew', 'Male', 'MCA', 2, 7.90, 'Kannur'),
(110, 'Akhila S', 'Female', 'BSc CS', 6, 8.90, 'Palakkad');

SELECT * FROM Students;

INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(201, 'Python Programming', 'John Mathew', 5000.00, 30),
(202, 'Web Development', 'Anil Kumar', 6500.00, 45),
(203, 'Data Science', 'Priya Thomas', 8000.00, 60),
(204, 'Cyber Security', 'David Paul', 7000.00, 40);

SELECT * FROM TrainingPrograms;

INSERT INTO Registrations
(StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES
(101, 201, '2026-12-01', 'Registered', NULL),
(102, 202, '2026-12-02', 'Completed', 85.50),
(103, 203, '2026-12-03', 'Completed', 92.00),
(104, 204, '2026-12-04', 'Registered', NULL),
(105, 201, '2026-12-05', 'Cancelled', NULL),
(106, 202, '2026-12-06', 'Completed', 88.00),
(107, 203, '2026-12-07', 'Registered', NULL),
(108, 204, '2026-12-08', 'Completed', 79.50),
(109, 201, '2026-12-09', 'Cancelled', NULL),
(110, 202, '2026-12-10', 'Registered', NULL),
(101, 203, '2026-12-11', 'Completed', 90.00),
(103, 204, '2026-12-12', 'Registered', NULL);

SELECT * FROM Registrations;

DESCRIBE Students;

DESCRIBE TrainingPrograms;

DESCRIBE Registrations;

DESCRIBE ScholarshipStudents;
