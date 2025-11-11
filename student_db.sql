-- SQL for Student Information Management System
CREATE DATABASE IF NOT EXISTS student_db;
USE student_db;

CREATE TABLE IF NOT EXISTS students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    course VARCHAR(100)
);

-- Example seed data
INSERT INTO students (name, email, course) VALUES
('Alice Johnson','alice@example.com','Computer Science'),
('Bob Singh','bob@example.com','Electronics');
