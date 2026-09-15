CREATE DATABASE student_management;	
USE student_management;
-- PART 1
 -- CREATE STUDENT TABLE--
 CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    date_of_birth DATE,
    gender VARCHAR(10)
);
 
 -- CREATE INSTRUCTORS TABLE--
CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    instructor_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

-- CREATE COURSES TABLE--
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    instructor_id INT,
    
    FOREIGN KEY (instructor_id)
    REFERENCES instructors(instructor_id)
);

-- CREATE ENROLLMENT TABLE--
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

-- CREATE GRADE TABLE--
CREATE TABLE grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT,
    score DECIMAL(5,2),
    
    FOREIGN KEY (enrollment_id)
    REFERENCES enrollments(enrollment_id)
);

-- PART 2-- DATA INSERTION--
-- INSERT 20 STUDENTS--
INSERT INTO students
(first_name, last_name, email, date_of_birth, gender)
VALUES
('John', 'Adeyemi', 'john.adeyemi@email.com', '2004-05-12', 'Male'),
('Mary', 'Okafor', 'mary.okafor@email.com', '2003-08-20', 'Female'),
('David', 'Adebayo', 'david.adebayo@email.com', '2005-01-15', 'Male'),
('Sarah', 'Ibrahim', 'sarah.ibrahim@email.com', '2004-11-03', 'Female'),
('Michael', 'Ojo', 'michael.ojo@email.com', '2002-07-25', 'Male'),
('Grace', 'Eze', 'grace.eze@email.com', '2005-03-18', 'Female'),
('Daniel', 'Bello', 'daniel.bello@email.com', '2003-09-10', 'Male'),
('Esther', 'Musa', 'esther.musa@email.com', '2004-12-22', 'Female'),
('Samuel', 'Okoro', 'samuel.okoro@email.com', '2002-04-14', 'Male'),
('Jennifer', 'Aliyu', 'jennifer.aliyu@email.com', '2005-06-30', 'Female'),
('Peter', 'Williams', 'peter.williams@email.com', '2003-02-11', 'Male'),
('Ruth', 'Johnson', 'ruth.johnson@email.com', '2004-10-05', 'Female'),
('Joseph', 'Emeka', 'joseph.emeka@email.com', '2002-01-27', 'Male'),
('Blessing', 'Usman', 'blessing.usman@email.com', '2005-07-19', 'Female'),
('Emmanuel', 'Obi', 'emmanuel.obi@email.com', '2003-05-08', 'Male'),
('Faith', 'Lawal', 'faith.lawal@email.com', '2004-09-16', 'Female'),
('Anthony', 'Nwachukwu', 'anthony.nwachukwu@email.com', '2002-12-01', 'Male'),
('Helen', 'Garba', 'helen.garba@email.com', '2005-02-24', 'Female'),
('Isaac', 'Chukwu', 'isaac.chukwu@email.com', '2003-06-13', 'Male'),
('Deborah', 'Yusuf', 'deborah.yusuf@email.com', '2004-03-29', 'Female');

-- INSERT 5 INSTRUCTORS--
INSERT INTO instructors
(instructor_name, email)
VALUES
('Dr. James Brown', 'james.brown@school.com'),
('Mrs. Linda Smith', 'linda.smith@school.com'),
('Mr. Robert Johnson', 'robert.johnson@school.com'),
('Dr. Michael Williams', 'michael.williams@school.com'),
('Mrs. Susan Davis', 'susan.davis@school.com');

-- INSERT 8 COURSES--
INSERT INTO courses
(course_name, instructor_id)
VALUES
('Database Management', 1),
('Web Development', 2),
('Data Analysis', 3),
('Computer Programming', 4),
('Software Engineering', 5),
('Computer Networks', 1),
('Information Systems', 2),
('Cyber Security', 3);

-- INSERT 40 ENROLLMENT--
INSERT INTO enrollments
(student_id, course_id, enrollment_date)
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
(6, 5, '2026-01-20'),
(11, 5, '2026-01-21'),
(16, 5, '2026-01-21'),
(20, 5, '2026-01-22'),

(2, 6, '2026-01-22'),
(7, 6, '2026-01-23'),
(12, 6, '2026-01-23'),
(17, 6, '2026-01-24'),
(19, 6, '2026-01-24'),

(3, 7, '2026-01-25'),
(8, 7, '2026-01-25'),
(13, 7, '2026-01-26'),
(18, 7, '2026-01-26'),
(20, 7, '2026-01-27'),

(4, 8, '2026-01-27'),
(9, 8, '2026-01-28'),
(14, 8, '2026-01-28'),
(15, 8, '2026-01-29'),
(19, 8, '2026-01-29');

-- INSERT 40 GRADES--
INSERT INTO grades
(enrollment_id, score)
VALUES
(1, 85),
(2, 72),
(3, 91),
(4, 67),
(5, 48),

(6, 88),
(7, 76),
(8, 93),
(9, 45),
(10, 81),

(11, 90),
(12, 74),
(13, 86),
(14, 59),
(15, 95),

(16, 78),
(17, 49),
(18, 82),
(19, 68),
(20, 87),

(21, 92),
(22, 79),
(23, 96),
(24, 88),
(25, 73),

(26, 65),
(27, 84),
(28, 91),
(29, 47),
(30, 80),

(31, 89),
(32, 75),
(33, 94),
(34, 52),
(35, 86),

(36, 71),
(37, 97),
(38, 69),
(39, 44),
(40, 83);

-- PART 3: SQL QUERY QUESTIONS--
-- DISPLAY ALL STUDENTS WITH THEIR ENROLLED COURSES--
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

-- SHOW EACH INSTRUCTOR AND THEIR COURSES
SELECT
    i.instructor_name,
    c.course_name
FROM instructors i
LEFT JOIN courses c
    ON i.instructor_id = c.instructor_id
ORDER BY i.instructor_name;

-- STUDENTS WHO SCORED ABOVE 80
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

-- AVERAGE SCORE FOR EACH COURSE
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

-- TOTAL NUMBER OF EACH STUDENTS IN EACH COURSE--
SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_students DESC;

-- TOP 5 HIGHEST SCORING STUDENTS--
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

-- STUDENT WHO SCORED BELOW 50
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
ORDER BY g.score;

-- DISPLAY COURSES WITH MORE THAN 5 STUDENTS ENROLLED
SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM courses c
JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.student_id) > 5;

-- FIND THE YOUNGEST STUDENT
SELECT
    student_id,
    first_name,
    last_name,
    date_of_birth
FROM students
ORDER BY date_of_birth DESC
LIMIT 1;

-- FIND THE OLDEST STUDENT
SELECT
    student_id,
    first_name,
    last_name,
    date_of_birth
FROM students
ORDER BY date_of_birth ASC
LIMIT 1;

-- SHOW STUDENTS THAT ARE NOT ENROLLED IN ANY COURSE
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name
FROM students s
LEFT JOIN enrollments e
    ON s.student_id = e.student_id
WHERE e.student_id IS NULL;

-- COUNT HOW MANY STUDENTS THE INSTRUCTOR IS TEACHING
SELECT
    i.instructor_name,
    COUNT(e.student_id) AS total_students
FROM instructors i
LEFT JOIN courses c
    ON i.instructor_id = c.instructor_id
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY i.instructor_id, i.instructor_name
ORDER BY total_students DESC;

