/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Course table Creation
Purpose      : Create library_db
Author       : Amal Reji
Date         : 02-12-2026
--------------------------------------------------
*/
-- Create Database
CREATE DATABASE  library_db;

-- Select Database
USE library_db;

-- Create BOOK Table
CREATE TABLE BOOK (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(10,2) CHECK (price > 0),
    publication_year INT CHECK (publication_year >= 1900)
);

-- Create MEMBER Table
CREATE TABLE MEMBER (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(20) DEFAULT 'Regular',
    age INT CHECK (age >= 18)
);

-- Display Tables
SHOW TABLES;

-- Describe BOOK Table
DESCRIBE book;

-- Describe MEMBER Table
DESCRIBE member;