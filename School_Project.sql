-- ========================================
-- School Management System - MySQL Script
-- ========================================

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS school_db;
USE school_db;

-- 2. Create Tables

-- Students Table
CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    class VARCHAR(10)
);

-- Teachers Table
CREATE TABLE IF NOT EXISTS teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    subject VARCHAR(50)
);

-- Courses Table
CREATE TABLE IF NOT EXISTS courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

-- Enrollments Table
CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Attendance Table
CREATE TABLE IF NOT EXISTS attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    date DATE,
    status ENUM('Present','Absent') DEFAULT 'Present',
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Marks Table
CREATE TABLE IF NOT EXISTS marks (
    marks_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained INT,
    total_marks INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- 3. Insert Sample Data

-- Students
INSERT INTO students (name, age, class) VALUES
('Vishwa', 20, 'BSc'),
('Ravi', 19, 'BSc'),
('Anita', 21, 'BA');

-- Teachers
INSERT INTO teachers (name, subject) VALUES
('Mr. Sharma', 'Math'),
('Ms. Priya', 'English');

-- Courses
INSERT INTO courses (course_name, teacher_id) VALUES
('Algebra', 1),
('Literature', 2);

-- Enrollments
INSERT INTO enrollments (student_id, course_id) VALUES
(1, 1),
(2, 1),
(3, 2);

-- Attendance
INSERT INTO attendance (student_id, course_id, date, status) VALUES
(1, 1, '2025-11-01', 'Present'),
(2, 1, '2025-11-01', 'Absent'),
(3, 2, '2025-11-01', 'Present');

-- Marks
INSERT INTO marks (student_id, course_id, marks_obtained, total_marks) VALUES
(1, 1, 85, 100),
(2, 1, 75, 100),
(3, 2, 90, 100);

-- 4. Sample Queries to Test

-- View all students
SELECT * FROM students;

-- View all teachers
SELECT * FROM teachers;

-- View all courses with teacher names
SELECT c.course_name, t.name AS teacher
FROM courses c
JOIN teachers t ON c.teacher_id = t.teacher_id;

-- View all enrollments with student and course names
SELECT s.name AS student, c.course_name
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- View attendance
SELECT s.name AS student, c.course_name, a.date, a.status
FROM attendance a
JOIN students s ON a.student_id = s.student_id
JOIN courses c ON a.course_id = c.course_id;

-- View marks
SELECT s.name AS student, c.course_name, m.marks_obtained, m.total_marks
FROM marks m
JOIN students s ON m.student_id = s.student_id
JOIN courses c ON m.course_id = c.course_id;
