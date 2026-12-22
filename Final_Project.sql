DROP DATABASE IF EXISTS UniversityCourseManagement;
CREATE DATABASE UniversityCourseManagement;
USE UniversityCourseManagement;

-- ===========================================STUDENT TABLE=======================================================
CREATE TABLE students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(20) NOT NULL,
    LastName VARCHAR(20) NOT NULL,
    Email VARCHAR(50) NOT NULL UNIQUE,
    BirthDate DATE NOT NULL,
    EnrollmentDate DATE NOT NULL
);

INSERT INTO students (FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
('Aarav', 'Patel', 'aaravpatel101@gmail.com', '2004-05-14', '2023-07-01'),
('Diya', 'Shah', 'diyashah202@gmail.com', '2005-01-22', '2023-07-01'),
('Rohan', 'Mehta', 'rohanmehta303@gmail.com', '2003-11-09', '2022-07-01'),
('Ananya', 'Desai', 'ananyadesai404@gmail.com', '2004-08-30', '2023-07-01'),
('Kabir', 'Joshi', 'kabirjoshi505@gmail.com', '2005-03-18', '2024-07-01'),
('Meera', 'Nair', 'meeranair606@gmail.com', '2004-12-04', '2023-07-01'),
('Vikram', 'Rao', 'vikramrao707@gmail.com', '2003-06-27', '2022-07-01'),
('Arjun', 'Verma', 'arjunverma909@gmail.com', '2004-04-12', '2023-07-01'),
('Priya', 'Sharma', 'priyasharma110@gmail.com', '2005-07-19', '2024-07-01'),
('Karan', 'Malhotra', 'karanmalhotra111@gmail.com', '2003-10-25', '2022-07-01'),
('Sneha', 'Kulkarni', 'snehakulkarni808@gmail.com', '2005-09-11', '2024-07-01'),
('Manogya', 'Dubey', 'manogyadubey1@gmail.com', '2005-09-11', '2024-07-01'),
('Vivaan', 'Kapoor', 'vivaankapoor1010@gmail.com', '2004-02-14', '2023-07-01'),
('Ishita', 'Bhatt', 'ishitabhatt1011@gmail.com', '2005-06-03', '2024-07-01'),
('Aditya', 'Chauhan', 'adityachauhan1012@gmail.com', '2003-09-19', '2022-07-01'),
('Nandini', 'Iyer', 'nandniiyer1013@gmail.com', '2004-11-28', '2023-07-01'),
('Siddharth', 'Menon', 'siddharthmenon1014@gmail.com', '2005-01-15', '2024-07-01'),
('Kavya', 'Reddy', 'kavyareddy1015@gmail.com', '2004-07-22', '2023-07-01'),
('Riya', 'Chopra', 'riyachopra1016@gmail.com', '2004-03-08', '2023-07-01'),
('Dev', 'Trivedi', 'devtrivedi1017@gmail.com', '2005-08-17', '2024-07-01'),
('Pooja', 'Sinha', 'poojasinha1018@gmail.com', '2003-12-21', '2022-07-01'),
('Harsh', 'Agarwal', 'harshagarwal1019@gmail.com', '2004-10-05', '2023-07-01'),
('Tanvi', 'Pandey', 'tanvipandey1020@gmail.com', '2005-04-29', '2024-07-01'),
('Nikhil', 'Saxena', 'nikhilsaxena1021@gmail.com', '2003-07-11', '2022-07-01'),
('Simran', 'Gill', 'simrangill1022@gmail.com', '2004-06-14', '2023-07-01');

-- ===========================================DEPARTMENTS TABLE=======================================================
CREATE TABLE departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(50) NOT NULL
);

INSERT INTO departments (DepartmentName) VALUES
('Computer Science'),
('IT'),
('AI & ML'),
('BCA'),
('MCA'),
('Mathematics'),
('Physics'),
('Commerce');

-- ===========================================COURSE TABLE=======================================================
CREATE TABLE courses (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(30) NOT NULL,
    DepartmentID INT NOT NULL,
    Credit INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES departments(DepartmentID)
) AUTO_INCREMENT = 101;

INSERT INTO courses (CourseName, DepartmentID, Credit) VALUES
('DBMS', 1, 4),
('Operating Systems', 1, 4),
('Computer Networks', 1, 4),
('Data Structures', 1, 4),
('SQL', 1, 3),
('Software Engg', 1, 3),
('Web Development', 2, 3),
('Neural Networks', 3, 4),
('Machine Learning', 3, 4),
('Deep Learning', 3, 4),
('NLP Fundamentals', 3, 3),
('Computer Vision', 3, 4),
('Reinforcement RL', 3, 3),
('OOP with Java', 4, 3),
('Cloud Computing', 5, 4),
('Linear Algebra', 6, 3),
('Calculus I', 6, 4),
('Probability Theory', 6, 4),
('Discrete Math', 6, 3),
('Differential Eqns', 6, 4),
('Number Theory', 6, 3),
('Optics & Waves', 7, 3),
('Financial Acct', 8, 3);

-- ===========================================INSTRUCTORS TABLE=======================================================
CREATE TABLE instructors (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(20) NOT NULL,
    LastName VARCHAR(20) NOT NULL,
    Email VARCHAR(50) NOT NULL UNIQUE,
    DepartmentID INT NOT NULL,
    Salary INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES departments(DepartmentID)
);

INSERT INTO instructors (FirstName, LastName, Email, DepartmentID, Salary) VALUES
('Rajesh', 'Parmar',  'rajeshparmar101@gmail.com',  1, 55000),
('Kavita', 'Shukla',  'kavitashukla102@gmail.com',  1, 52000),
('Amit',   'Trivedi', 'amittrivedi201@gmail.com',   2, 48000),
('Neha',   'Bhatt',   'nehabhatt301@gmail.com',     3, 50000),
('Suresh', 'Modi',    'sureshmodi401@gmail.com',    4, 46000),
('Pooja',  'Kapoor',  'poojakapoor501@gmail.com',   5, 47000),
('Deepak', 'Vyas',    'deepakvyas601@gmail.com',    6, 49000),
('Priya',  'Joshi',   'priyajoshi701@gmail.com',    7, 51000),
('Harsh',  'Chauhan', 'harshchauhan801@gmail.com',  8, 53000);

-- ===========================================ENROLLMENTS TABLE=======================================================
CREATE TABLE enrollments (
    EnrollmentsID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentsDate DATE NOT NULL,
    UNIQUE KEY uq_student_course (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES courses(CourseID)
);

INSERT INTO enrollments (StudentID, CourseID, EnrollmentsDate)
VALUES
(1, 109, '2026-07-05'),
(2, 109, '2020-07-05'),
(3, 109, '2026-07-06'),
(4, 109, '2024-07-06'),
(5, 109, '2022-07-07'),
(6, 109, '2022-07-07'),
(7, 109, '2023-07-08'),
(8, 109, '2022-07-08'),
(9, 109, '2020-07-09'),
(10, 109, '2022-07-09'),
(11, 109, '2026-07-10'),
(12, 109, '2026-07-10'),
(13, 101, '2022-07-11'),
(14, 102, '2025-07-11'),
(15, 103, '2021-07-12'),
(16, 104, '2020-07-12'),
(17, 105, '2021-07-13'),
(18, 106, '2021-07-13'),
(19, 107, '2022-07-14'),
(20, 108, '2020-07-14'),
(21, 110, '2026-07-15'),
(22, 101, '2023-07-15'),
(23, 102, '2026-07-16'),
(1, 103, '2020-07-16'),
(2, 104, '2026-07-17'),
(3, 105, '2026-07-17');

-- ======================================== QUERIES PERFORM FROM HERE...=====================================

-- --------------------------------------------- 1. QUESTION (CRUD)-------------------------------------------------
SELECT * FROM students;

-- Demonstrates an actual update affecting rows, then restores the official name
UPDATE departments
SET DepartmentName = 'CS'
WHERE DepartmentID = 1;
SELECT * FROM departments;

UPDATE departments
SET DepartmentName = 'Computer Science'
WHERE DepartmentName = 'CS';
SELECT * FROM departments;

SELECT * FROM courses;
SELECT * FROM instructors;


DELETE FROM enrollments
WHERE EnrollmentsID = 9;
SELECT * FROM enrollments;

-- --------------------------------------------- 2. QUESTION---------------------------------------------------------
SELECT *
FROM students
WHERE YEAR(EnrollmentDate) > 2022;

-- --------------------------------------------- 3. QUESTION---------------------------------------------------------
SELECT
    d.DepartmentID,
    d.DepartmentName,
    c.CourseID,
    c.CourseName
FROM departments d
INNER JOIN courses c
    ON d.DepartmentID = c.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- --------------------------------------------- 4. QUESTION---------------------------------------------------------
SELECT
    c.CourseID,
    c.CourseName,
    COUNT(e.StudentID) AS StudentCount
FROM enrollments e
LEFT JOIN courses c
    ON e.CourseID = c.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- --------------------------------------------- 5. QUESTION---------------------------------------------------------
SELECT
    s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    'ENROLL IN BOTH SQL AND DS' AS `ENROLL IN BOTH SQL AND DS`
FROM students s
JOIN enrollments e ON s.StudentID = e.StudentID
JOIN courses c     ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- --------------------------------------------- 6. QUESTION---------------------------------------------------------
SELECT DISTINCT
    s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    'ENROLLED IN SQL OR DS' AS `ENROLLED IN SQL OR DS`
FROM students s
JOIN enrollments e ON s.StudentID = e.StudentID
JOIN courses c     ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('SQL', 'Data Structures');

-- --------------------------------------------- 7. QUESTION---------------------------------------------------------
SELECT
    AVG(Credit) AS Average_Credit
FROM courses;

-- --------------------------------------------- 8. QUESTION---------------------------------------------------------
SELECT
    i.InstructorID,
    CONCAT(i.FirstName, ' ', i.LastName) AS Full_Name,
    i.DepartmentID,
    i.Salary
FROM instructors i
JOIN departments d
    ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science'
  AND i.Salary = (
      SELECT MAX(i2.Salary)
      FROM instructors i2
      JOIN departments d2
          ON i2.DepartmentID = d2.DepartmentID
      WHERE d2.DepartmentName = 'Computer Science'
  );

-- --------------------------------------------- 9. QUESTION---------------------------------------------------------
SELECT
    d.DepartmentID,
    d.DepartmentName,
    COUNT(DISTINCT e.StudentID) AS StudentCounts
FROM departments d
INNER JOIN courses c
    ON c.DepartmentID = d.DepartmentID
INNER JOIN enrollments e
    ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- --------------------------------------------- 10. QUESTION---------------------------------------------------------
SELECT
    s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseName,
    e.EnrollmentsDate
FROM students s
INNER JOIN enrollments e
    ON s.StudentID = e.StudentID
INNER JOIN courses c
    ON c.CourseID = e.CourseID;

-- --------------------------------------------- 11. QUESTION---------------------------------------------------------
SELECT
    s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseName,
    e.EnrollmentsDate
FROM students s
LEFT JOIN enrollments e
    ON s.StudentID = e.StudentID
LEFT JOIN courses c
    ON e.CourseID = c.CourseID;

-- --------------------------------------------- 12. QUESTION---------------------------------------------------------
SELECT
    c.CourseID,
    c.CourseName,
    s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName
FROM students s
INNER JOIN enrollments e
    ON s.StudentID = e.StudentID
INNER JOIN courses c
    ON c.CourseID = e.CourseID
WHERE c.CourseID IN (
    SELECT CourseID
    FROM enrollments
    GROUP BY CourseID
    HAVING COUNT(DISTINCT StudentID) > 10
);

-- --------------------------------------------- 13. QUESTION---------------------------------------------------------
SELECT
    StudentID,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS Year_OF_Enrollment
FROM students;

-- --------------------------------------------- 14. QUESTION---------------------------------------------------------
SELECT
    InstructorID,
    FirstName,
    LastName,
    CONCAT(FirstName, ' ', LastName) AS Full_Name
FROM instructors;

-- --------------------------------------------- 15. QUESTION---------------------------------------------------------
SELECT
    CourseID,
    CourseName,
    EnrolledStudents,
    SUM(EnrolledStudents) OVER (ORDER BY CourseID) AS RunningTotalStudents
FROM (
    SELECT
        c.CourseID,
        c.CourseName,
        COUNT(DISTINCT e.StudentID) AS EnrolledStudents
    FROM courses c
    INNER JOIN enrollments e
        ON c.CourseID = e.CourseID
    GROUP BY
        c.CourseID,
        c.CourseName
) AS course_counts
ORDER BY CourseID;

-- --------------------------------------------- 16. QUESTION---------------------------------------------------------
SELECT
    s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    s.EnrollmentDate,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, s.EnrollmentDate, CURDATE()) > 4 THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel
FROM students s
ORDER BY s.EnrollmentDate, s.StudentID;