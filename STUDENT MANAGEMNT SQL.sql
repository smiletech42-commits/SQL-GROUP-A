CREATE DATABASE student_management;
USE student_management;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10)
);

CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    instructor_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

-- PART 2--
INSERT INTO instructors (instructor_name, email)
VALUES
('John Smith', 'john.smith@school.com'),
('Mary Johnson', 'mary.johnson@school.com'),
('David Williams', 'david.williams@school.com'),
('Sarah Brown', 'sarah.brown@school.com'),
('Michael Davis', 'michael.davis@school.com');

INSERT INTO courses (course_name, instructor_id)
VALUES
('Database Management', 1),
('Business Administration', 2),
('Financial Accounting', 3),
('Marketing Management', 4),
('Statistics', 5),
('Computer Programming', 1),
('Economics', 2),
('Data Analysis', 3);

INSERT INTO students
(first_name, last_name, email, date_of_birth, gender)
VALUES
('James', 'Anderson', 'james.anderson@email.com', '2002-03-15', 'Male'),
('Sarah', 'Williams', 'sarah.williams@email.com', '2001-07-22', 'Female'),
('Daniel', 'Brown', 'daniel.brown@email.com', '2003-01-10', 'Male'),
('Jennifer', 'Miller', 'jennifer.miller@email.com', '2002-11-05', 'Female'),
('Michael', 'Davis', 'michael.davis@email.com', '2000-09-18', 'Male'),
('Emily', 'Wilson', 'emily.wilson@email.com', '2003-04-25', 'Female'),
('David', 'Moore', 'david.moore@email.com', '2001-12-12', 'Male'),
('Jessica', 'Taylor', 'jessica.taylor@email.com', '2002-06-30', 'Female'),
('Robert', 'Thomas', 'robert.thomas@email.com', '2000-02-14', 'Male'),
('Ashley', 'Jackson', 'ashley.jackson@email.com', '2003-08-19', 'Female'),
('Christopher', 'White', 'christopher.white@email.com', '2001-05-21', 'Male'),
('Amanda', 'Harris', 'amanda.harris@email.com', '2002-10-08', 'Female'),
('Matthew', 'Martin', 'matthew.martin@email.com', '2000-01-27', 'Male'),
('Stephanie', 'Thompson', 'stephanie.thompson@email.com', '2003-03-11', 'Female'),
('Andrew', 'Garcia', 'andrew.garcia@email.com', '2001-09-03', 'Male'),
('Nicole', 'Martinez', 'nicole.martinez@email.com', '2002-12-20', 'Female'),
('Joshua', 'Robinson', 'joshua.robinson@email.com', '2000-07-07', 'Male'),
('Elizabeth', 'Clark', 'elizabeth.clark@email.com', '2003-05-16', 'Female'),
('Ryan', 'Rodriguez', 'ryan.rodriguez@email.com', '2001-11-29', 'Male'),
('Lauren', 'Lewis', 'lauren.lewis@email.com', '2002-04-02', 'Female');

INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES
(1, 1, '2026-01-10'),
(2, 1, '2026-01-10'),
(3, 1, '2026-01-11'),
(4, 1, '2026-01-11'),
(5, 1, '2026-01-12'),

(6, 2, '2026-01-12'),
(7, 2, '2026-01-13'),
(8, 2, '2026-01-13'),
(9, 2, '2026-01-14'),
(10, 2, '2026-01-14'),

(11, 3, '2026-01-15'),
(12, 3, '2026-01-15'),
(13, 3, '2026-01-16'),
(14, 3, '2026-01-16'),
(15, 3, '2026-01-17'),

(16, 4, '2026-01-17'),
(17, 4, '2026-01-18'),
(18, 4, '2026-01-18'),
(19, 4, '2026-01-19'),
(20, 4, '2026-01-19'),

(1, 5, '2026-01-20'),
(2, 5, '2026-01-20'),
(3, 5, '2026-01-21'),
(4, 5, '2026-01-21'),
(5, 5, '2026-01-22'),

(6, 6, '2026-01-22'),
(7, 6, '2026-01-23'),
(8, 6, '2026-01-23'),
(9, 6, '2026-01-24'),
(10, 6, '2026-01-24'),

(11, 7, '2026-01-25'),
(12, 7, '2026-01-25'),
(13, 7, '2026-01-26'),
(14, 7, '2026-01-26'),
(15, 7, '2026-01-27'),

(16, 8, '2026-01-27'),
(17, 8, '2026-01-28'),
(18, 8, '2026-01-28'),
(19, 8, '2026-01-29'),
(20, 8, '2026-01-29');

-- to check--
SELECT COUNT(*) AS total_enrollments
FROM enrollments;

INSERT INTO grades (enrollment_id, score)
VALUES
(1, 85),
(2, 92),
(3, 76),
(4, 45),
(5, 88),
(6, 67),
(7, 91),
(8, 73),
(9, 49),
(10, 82),
(11, 95),
(12, 78),
(13, 84),
(14, 39),
(15, 90),
(16, 72),
(17, 88),
(18, 94),
(19, 47),
(20, 81),
(21, 89),
(22, 93),
(23, 75),
(24, 44),
(25, 87),
(26, 79),
(27, 68),
(28, 96),
(29, 52),
(30, 83),
(31, 91),
(32, 77),
(33, 86),
(34, 48),
(35, 80),
(36, 69),
(37, 97),
(38, 74),
(39, 42),
(40, 89);

SELECT COUNT(*) AS total_grades
FROM grades;

-- PART 3--
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN courses c
    ON e.course_id = c.course_id
ORDER BY s.student_id;

SELECT
    i.instructor_name,
    c.course_name
FROM instructors i
JOIN courses c
    ON i.instructor_id = c.instructor_id
ORDER BY i.instructor_name;

SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    g.score
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN grades g
    ON e.enrollment_id = g.enrollment_id
WHERE g.score > 80
ORDER BY g.score DESC;

SELECT
    c.course_name,
    ROUND(AVG(g.score), 2) AS average_score
FROM courses c
JOIN enrollments e
    ON c.course_id = e.course_id
JOIN grades g
    ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_id, c.course_name
ORDER BY average_score DESC;

SELECT
    c.course_name,
    COUNT(DISTINCT e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_students DESC;

SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    g.score
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN grades g
    ON e.enrollment_id = g.enrollment_id
ORDER BY g.score DESC
LIMIT 5;

SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    g.score
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN grades g
    ON e.enrollment_id = g.enrollment_id
WHERE g.score < 50
ORDER BY g.score ASC;

SELECT
    c.course_name,
    COUNT(DISTINCT e.student_id) AS total_students
FROM courses c
JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(DISTINCT e.student_id) > 5;

SELECT
    student_id,
    CONCAT(first_name, ' ', last_name) AS student_name,
    date_of_birth
FROM students
ORDER BY date_of_birth DESC
LIMIT 1;

SELECT
    student_id,
    CONCAT(first_name, ' ', last_name) AS student_name,
    date_of_birth
FROM students
ORDER BY date_of_birth ASC
LIMIT 1;

SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name
FROM students s
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

SELECT
    i.instructor_name,
    COUNT(DISTINCT e.student_id) AS total_students
FROM instructors i
LEFT JOIN courses c
    ON i.instructor_id = c.instructor_id
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY i.instructor_id, i.instructor_name
ORDER BY total_students DESC;