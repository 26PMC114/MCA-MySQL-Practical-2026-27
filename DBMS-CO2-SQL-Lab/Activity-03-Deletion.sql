USE college_db;

-- Q1. Delete a registration using its RegistrationID
DELETE FROM Registrations
WHERE RegistrationID = 3;

-- Verify Q1
SELECT * FROM Registrations
WHERE RegistrationID = 3;


-- Q2. Delete all cancelled registrations
DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify Q2
SELECT * FROM Registrations
WHERE Status = 'Cancelled';


-- Q3. Delete registrations belonging to a particular training programme
DELETE FROM Registrations
WHERE ProgramID = 201;

-- Verify Q3
SELECT * FROM Registrations
WHERE ProgramID = 201;


-- Q4. Verify that the intended records have been deleted

-- Verify RegistrationID 3
SELECT * FROM Registrations
WHERE RegistrationID = 3;

-- Verify cancelled registrations
SELECT * FROM Registrations
WHERE Status = 'Cancelled';

-- Verify ProgramID 201 registrations
SELECT * FROM Registrations
WHERE ProgramID = 201;


-- Q5. Attempt to delete a student who has an associated registration
DELETE FROM Students
WHERE StudentID = 101;

-- Check the foreign key deletion rule
SHOW CREATE TABLE Registrations;