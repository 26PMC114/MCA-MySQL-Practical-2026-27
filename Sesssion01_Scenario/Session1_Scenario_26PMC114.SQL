/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Session 1 Scenario
Topic        : Database Creation
Purpose      : Database Design and Implementation from a Scenario
Author       : Amal Reji
Date         : 05-12-2026
--------------------------------------------------
*/

#Step 1
-- Create the database
CREATE DATABASE citycare_db;
USE citycare_db;

#Step 2 & 3
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(50) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),
    CHECK (status IN ('Scheduled', 'Completed', 'Cancelled')) 
);

#Step 4
SHOW TABLES;
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;

#Step 5
INSERT INTO department (department_name, floor_number)
VALUES('Cardiology', 2),('Pediatrics', 3);

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES ('REG101', 'Dr. Ravi Rajan', 'Cardiologist',
 'ravi@gmail.com', 1),
('REG102', 'Dr. Merlin Mathew', 'Pediatrician',
 'merlin@gmail.com', 2);
 
 INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('Rio John', '2000-05-15', '9876543210', 'A+'),
('Ann Thomas', '1998-08-20', '9876543211', 'O+');

INSERT INTO appointment
(appointment_date, appointment_time, doctor_id, patient_id)
VALUES('2026-12-10', '10:00:00', 1, 1),
('2026-12-11', '11:30:00', 2, 2); 

#Step 6
#1
INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES ('REG103', 'Dr. John Mathew', 'Surgeon','john@gmail.com', 955);
-- Reason for error : the department_id value 955 does not exist in the department table, so the foreign key constraint prevents inserting the doctor.

#2
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('Adon Jince', '2006-04-10', '9876543212', 'C+');
-- Reason for error : the blood group 'C+' is not allowed by the CHECK constraint in your patient table.

#3
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('Charles Tom ', '2000-06-12', '7894561235', 'B+');

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES('David John ', '1999-03-20', '7894561235', 'O-');
-- Reason for error : he phone number already exists in the patient table. Duplicate phone numbers are not allowed.

#4
INSERT INTO doctor
(registration_number, specialization, email, department_id)
VALUES('REG104', 'Anesthesia', 'anesthesia@gmail.com', 1);
-- Reason for error : The doctor_name field is missing in your INSERT query, and it does not allow NULL values.
