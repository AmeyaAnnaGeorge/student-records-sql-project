-- 1. Create the database (run only ONCE or add check)
--CREATE DATABASE StudentRecordsDB;
GO
USE StudentRecordsDB;
GO

-- 2. Drop tables if they exist (optional, makes script rerunnable)
DROP TABLE IF EXISTS Grades;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Teachers;

-- 3. Create tables
CREATE TABLE Students (
  student_id INT PRIMARY KEY IDENTITY(1,1),
  name NVARCHAR(255),
  email NVARCHAR(255),
  phone_number NVARCHAR(15),
  enrollment_date DATE
);

CREATE TABLE Teachers (
  teacher_id INT PRIMARY KEY IDENTITY(1,1),
  name NVARCHAR(255),
  email NVARCHAR(255),
  hire_date DATE
);

CREATE TABLE Courses (
  course_id INT PRIMARY KEY IDENTITY(1,1),
  course_name NVARCHAR(255),
  teacher_id INT,
  FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);

CREATE TABLE Enrollments (
  enrollment_id INT PRIMARY KEY IDENTITY(1,1),
  student_id INT,
  course_id INT,
  enrollment_date DATE DEFAULT (GETDATE()),
  FOREIGN KEY (student_id) REFERENCES Students(student_id),
  FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Grades (
  grade_id INT PRIMARY KEY IDENTITY(1,1),
  enrollment_id INT,
  grade NVARCHAR(2),
  FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id)
);

-- 4. Insert sample data
INSERT INTO Teachers (name, email, hire_date) VALUES
('Dr. Smith', 'smith@example.com', '2022-07-01'),
('Dr. Jones', 'jones@example.com', '2023-03-13');

INSERT INTO Courses (course_name, teacher_id) VALUES
('Mathematics', 1),
('Physics', 2);

INSERT INTO Students (name, email, phone_number, enrollment_date) VALUES
('Alice Green', 'alice@example.com', '1234567890', '2025-11-01'),
('Bob Brown', 'bob@example.com', '0987654321', '2025-11-02');

INSERT INTO Enrollments (student_id, course_id) VALUES
(1, 1), -- Alice in Mathematics
(2, 2); -- Bob in Physics

INSERT INTO Grades (enrollment_id, grade) VALUES
(1, 'A'), (2, 'B');

-- 5. Sample queries
SELECT * FROM Students;

SELECT e.enrollment_id, s.name AS student, c.course_name, e.enrollment_date
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;

SELECT g.grade_id, s.name AS student, c.course_name, g.grade
FROM Grades g
JOIN Enrollments e ON g.enrollment_id = e.enrollment_id
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;

