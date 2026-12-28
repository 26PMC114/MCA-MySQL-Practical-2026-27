/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 1
Topic        : Updating existing records
Purpose      : Updating existing records 
Author       : Amal Reji
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

#1
-- Change the city of a particular student
UPDATE Students
SET City = 'Ernakulam'
WHERE StudentID = 101;
SELECT * FROM Students
WHERE StudentID = 101;

#2
UPDATE Students
SET CGPA = 8.60
WHERE StudentID = 102;
SELECT StudentID, StudentName, CGPA
FROM Students
WHERE StudentID = 102;

#3
UPDATE TrainingPrograms
SET Fee = Fee + (Fee * 0.10)
WHERE ProgramID = 201;
SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;


#4
UPDATE Registrations
SET Status = 'Completed'
WHERE StudentID = 101
AND ProgramID = 201
AND Status = 'Registered';
SELECT * FROM Registrations
WHERE StudentID = 101
AND ProgramID = 201;

#5
UPDATE Registrations
SET Score = 85.00
WHERE ProgramID = 202;
SELECT * FROM Registrations
WHERE ProgramID = 202;

#6
UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 204;
SELECT * FROM Registrations
WHERE ProgramID = 204;


