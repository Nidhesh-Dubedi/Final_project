CREATE DATABASE UniversityCourseManagement;
USE UniversityCourseManagement;

-- =========================================== STUDENT TABLE ===========================================
CREATE TABLE students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(20) NOT NULL,
    LastName VARCHAR(20) NOT NULL,
    Email VARCHAR(50) NOT NULL UNIQUE,
    BirthDate DATE NOT NULL,
    EnrollmentDate DATE NOT NULL
);

INSERT INTO students (FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
('Aarav', 'Patel', 'aaravpatel101@gmail.com', '2005-05-14', '2023-07-01'),
('Diya', 'Shah', 'diyashah202@gmail.com', '2005-01-22', '2023-07-01'),
('Rohan', 'Mehta', 'rohanmehta303@gmail.com', '2002-11-09', '2020-07-01'),
('Ananya', 'Desai', 'ananyadesai404@gmail.com', '2005-08-30', '2023-07-01'),
('Kabir', 'Joshi', 'kabirjoshi505@gmail.com', '2006-03-18', '2024-07-01'),
('Meera', 'Nair', 'meeranair606@gmail.com', '2005-12-04', '2023-07-01'),
('Vikram', 'Rao', 'vikramrao707@gmail.com', '2002-06-27', '2020-07-01'),
('Arjun', 'Verma', 'arjunverma909@gmail.com', '2005-04-12', '2023-07-01'),
('Priya', 'Sharma', 'priyasharma110@gmail.com', '2006-07-19', '2024-07-01'),
('Karan', 'Malhotra', 'karanmalhotra111@gmail.com', '2002-10-25', '2020-07-01'),
('Sneha', 'Kulkarni', 'snehakulkarni808@gmail.com', '2006-09-11', '2024-07-01'),
('Manogya', 'Dubey', 'manogyadubey1@gmail.com', '2006-09-11', '2024-07-01'),
('Vivaan', 'Kapoor', 'vivaankapoor1010@gmail.com', '2005-02-14', '2023-07-01'),
('Ishita', 'Bhatt', 'ishitabhatt1011@gmail.com', '2006-06-03', '2024-07-01'),
('Aditya', 'Chauhan', 'adityachauhan1012@gmail.com', '2002-09-19', '2020-07-01'),
('Nandini', 'Iyer', 'nandiniiyer1013@gmail.com', '2005-11-28', '2023-07-01'),
('Siddharth', 'Menon', 'siddharthmenon1014@gmail.com', '2006-01-15', '2024-07-01'),
('Kavya', 'Reddy', 'kavyareddy1015@gmail.com', '2005-07-22', '2023-07-01'),
('Riya', 'Chopra', 'riyachopra1016@gmail.com', '2005-03-08', '2023-07-01'),
('Dev', 'Trivedi', 'devtrivedi1017@gmail.com', '2006-08-17', '2024-07-01'),
('Pooja', 'Sinha', 'poojasinha1018@gmail.com', '2003-12-21', '2021-07-01'),
('Harsh', 'Agarwal', 'harshagarwal1019@gmail.com', '2005-10-05', '2023-07-01'),
('Tanvi', 'Pandey', 'tanvipandey1020@gmail.com', '2006-04-29', '2024-07-01'),
('Nikhil', 'Saxena', 'nikhilsaxena1021@gmail.com', '2003-07-11', '2021-07-01'),
('Simran', 'Gill', 'simrangill1022@gmail.com', '2005-06-14', '2023-07-01'),
('Yash', 'Solanki', 'yashsolanki1023@gmail.com', '2003-05-12', '2021-07-01'),
('Aditi', 'Kulkarni', 'aditikulkarni1024@gmail.com', '2005-05-12', '2023-07-01'),
('Manan', 'Thakkar', 'mananthakkar1025@gmail.com', '2006-05-12', '2024-07-01'),
('Khushi', 'Rawal', 'khushirawal1026@gmail.com', '2006-05-12', '2024-07-01'),
('Parth', 'Barot', 'parthbarot1027@gmail.com', '2007-05-12', '2025-07-01');

-- =========================================== DEPARTMENTS TABLE ===========================================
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

-- =========================================== COURSE TABLE ===========================================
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

-- =========================================== INSTRUCTORS TABLE ===========================================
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
('Rajesh', 'Parmar', 'rajeshparmar101@gmail.com', 1, 55000),
('Kavita', 'Shukla', 'kavitashukla102@gmail.com', 1, 52000),
('Amit', 'Trivedi', 'amittrivedi201@gmail.com', 2, 48000),
('Neha', 'Bhatt', 'nehabhatt301@gmail.com', 3, 50000),
('Suresh', 'Modi', 'sureshmodi401@gmail.com', 4, 46000),
('Pooja', 'Kapoor', 'poojakapoor501@gmail.com', 5, 47000),
('Deepak', 'Vyas', 'deepakvyas601@gmail.com', 6, 49000),
('Priya', 'Joshi', 'priyajoshi701@gmail.com', 7, 51000),
('Harsh', 'Chauhan', 'harshchauhan801@gmail.com', 8, 53000);

-- =========================================== ENROLLMENTS TABLE ===========================================
CREATE TABLE enrollments (
    EnrollmentsID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentsDate DATE NOT NULL,
    UNIQUE KEY uq_student_course (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES courses(CourseID)
);

INSERT INTO enrollments (StudentID, CourseID, EnrollmentsDate) VALUES
(1, 109, '2025-07-05'),
(2, 109, '2024-07-25'),
(3, 109, '2020-07-23'),
(4, 109, '2023-07-19'),
(5, 109, '2024-07-25'),
(6, 109, '2023-07-06'),
(7, 109, '2022-07-18'),
(8, 109, '2024-07-08'),
(9, 109, '2025-07-22'),
(10, 109, '2020-07-15'),
(11, 109, '2024-07-14'),
(12, 109, '2024-07-09'),
(19, 109, '2024-07-20'),
(24, 109, '2023-07-15'),
(28, 101, '2025-07-06'),
(21, 101, '2021-07-22'),
(13, 101, '2025-07-22'),
(14, 101, '2024-07-05'),
(17, 101, '2024-07-06'),
(26, 101, '2021-07-16'),
(27, 101, '2024-07-13'),
(20, 101, '2026-07-05'),
(23, 101, '2024-07-21'),
(16, 101, '2024-07-09'),
(25, 101, '2024-07-11'),
(22, 101, '2024-07-16'),
(18, 101, '2023-07-10'),
(2, 104, '2025-07-24'),
(5, 104, '2024-07-08'),
(13, 104, '2024-07-21'),
(18, 104, '2025-07-10'),
(22, 104, '2025-07-09'),
(15, 104, '2021-07-18'),
(7, 104, '2021-07-08'),
(28, 104, '2025-07-15'),
(2, 105, '2024-07-12'),
(5, 105, '2025-07-24'),
(13, 105, '2024-07-10'),
(18, 105, '2024-07-06'),
(22, 105, '2025-07-10'),
(20, 105, '2026-07-20'),
(1, 105, '2024-07-24'),
(21, 102, '2021-07-08'),
(10, 102, '2020-07-18'),
(19, 102, '2025-07-06'),
(24, 102, '2021-07-05'),
(6, 102, '2023-07-23'),
(9, 102, '2024-07-20'),
(4, 102, '2025-07-16'),
(14, 102, '2025-07-19'),
(23, 103, '2024-07-11'),
(16, 103, '2024-07-11'),
(3, 103, '2021-07-22'),
(27, 103, '2025-07-16'),
(17, 103, '2024-07-16'),
(15, 103, '2021-07-12'),
(11, 106, '2026-07-06'),
(8, 106, '2025-07-20'),
(25, 106, '2024-07-16'),
(26, 106, '2021-07-09'),
(12, 107, '2024-07-20'),
(23, 107, '2025-07-06'),
(24, 107, '2021-07-10'),
(7, 107, '2021-07-08'),
(14, 107, '2026-07-14'),
(27, 107, '2023-07-15'),
(25, 107, '2024-07-20'),
(17, 108, '2026-07-24'),
(10, 108, '2020-07-11'),
(26, 108, '2022-07-05'),
(21, 108, '2021-07-21'),
(6, 108, '2025-07-23'),
(8, 108, '2025-07-10'),
(16, 110, '2024-07-05'),
(20, 110, '2025-07-05'),
(28, 110, '2026-07-14'),
(4, 110, '2025-07-17'),
(1, 110, '2025-07-20'),
(19, 111, '2025-07-17'),
(11, 111, '2025-07-23'),
(15, 111, '2022-07-22'),
(12, 111, '2026-07-06'),
(9, 112, '2026-07-09'),
(3, 112, '2021-07-16'),
(23, 112, '2026-07-05'),
(17, 112, '2026-07-21'),
(9, 113, '2024-07-14'),
(24, 113, '2022-07-07'),
(16, 113, '2023-07-07'),
(1, 114, '2024-07-24'),
(20, 114, '2026-07-18'),
(6, 114, '2024-07-05'),
(21, 114, '2022-07-12'),
(28, 114, '2024-07-06'),
(12, 114, '2024-07-14'),
(7, 115, '2021-07-24'),
(27, 115, '2025-07-22'),
(15, 115, '2020-07-20'),
(2, 115, '2025-07-07'),
(22, 115, '2023-07-12'),
(11, 116, '2025-07-22'),
(4, 116, '2024-07-17'),
(26, 116, '2021-07-17'),
(3, 116, '2021-07-10'),
(18, 117, '2025-07-21'),
(14, 117, '2024-07-24'),
(25, 117, '2024-07-17'),
(5, 118, '2025-07-08'),
(19, 118, '2025-07-22'),
(8, 118, '2025-07-16'),
(13, 118, '2023-07-08'),
(10, 119, '2020-07-14'),
(14, 119, '2025-07-13'),
(18, 119, '2025-07-07'),
(23, 122, '2024-07-07'),
(9, 122, '2026-07-18'),
(2, 122, '2023-07-12'),
(22, 123, '2025-07-07'),
(20, 123, '2026-07-23'),
(16, 123, '2025-07-25'),
(26, 123, '2023-07-18');

-- ======================================== QUERIES PERFORM FROM HERE =====================================

-- --------------------------------------------- 1. QUESTION (CRUD) ---------------------------------------
SELECT * FROM students;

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

-- --------------------------------------------- 2. QUESTION ----------------------------------------------
SELECT *
FROM students
WHERE YEAR(EnrollmentDate) > 2022;

-- --------------------------------------------- 3. QUESTION ----------------------------------------------
SELECT d.DepartmentID, d.DepartmentName, c.CourseID, c.CourseName
FROM departments d
INNER JOIN courses c ON d.DepartmentID = c.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- --------------------------------------------- 4. QUESTION ----------------------------------------------
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS StudentCount
FROM enrollments e
LEFT JOIN courses c ON e.CourseID = c.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- --------------------------------------------- 5. QUESTION ----------------------------------------------
SELECT s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    'ENROLL IN BOTH SQL AND DS' AS `ENROLL IN BOTH SQL AND DS`
FROM students s
JOIN enrollments e ON s.StudentID = e.StudentID
JOIN courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- --------------------------------------------- 6. QUESTION ----------------------------------------------
SELECT DISTINCT s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    'ENROLLED IN SQL OR DS' AS `ENROLLED IN SQL OR DS`
FROM students s
JOIN enrollments e ON s.StudentID = e.StudentID
JOIN courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('SQL', 'Data Structures');

-- --------------------------------------------- 7. QUESTION ----------------------------------------------
SELECT AVG(Credit) AS Average_Credit
FROM courses;

-- --------------------------------------------- 8. QUESTION ----------------------------------------------
SELECT i.InstructorID,
    CONCAT(i.FirstName, ' ', i.LastName) AS Full_Name,
    i.DepartmentID, i.Salary
FROM instructors i
JOIN departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science'
  AND i.Salary = (
      SELECT MAX(i2.Salary)
      FROM instructors i2
      JOIN departments d2 ON i2.DepartmentID = d2.DepartmentID
      WHERE d2.DepartmentName = 'Computer Science'
  );

-- --------------------------------------------- 9. QUESTION ----------------------------------------------
SELECT d.DepartmentID, d.DepartmentName, COUNT(DISTINCT e.StudentID) AS StudentCounts
FROM departments d
INNER JOIN courses c ON c.DepartmentID = d.DepartmentID
INNER JOIN enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- --------------------------------------------- 10. QUESTION ---------------------------------------------
SELECT s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseName, e.EnrollmentsDate
FROM students s
INNER JOIN enrollments e ON s.StudentID = e.StudentID
INNER JOIN courses c ON c.CourseID = e.CourseID;

-- --------------------------------------------- 11. QUESTION ---------------------------------------------
SELECT s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseName, e.EnrollmentsDate
FROM students s
LEFT JOIN enrollments e ON s.StudentID = e.StudentID
LEFT JOIN courses c ON e.CourseID = c.CourseID;

-- --------------------------------------------- 12. QUESTION ---------------------------------------------
SELECT c.CourseID, c.CourseName, s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName
FROM students s
INNER JOIN enrollments e ON s.StudentID = e.StudentID
INNER JOIN courses c ON c.CourseID = e.CourseID
WHERE c.CourseID IN (
    SELECT CourseID
    FROM enrollments
    GROUP BY CourseID
    HAVING COUNT(DISTINCT StudentID) > 10
);

-- --------------------------------------------- 13. QUESTION ---------------------------------------------
SELECT StudentID, EnrollmentDate, YEAR(EnrollmentDate) AS Year_OF_Enrollment
FROM students;

-- --------------------------------------------- 14. QUESTION ---------------------------------------------
SELECT InstructorID, FirstName, LastName,
    CONCAT(FirstName, ' ', LastName) AS Full_Name
FROM instructors;

-- --------------------------------------------- 15. QUESTION ---------------------------------------------
SELECT CourseID, CourseName, EnrolledStudents,
    SUM(EnrolledStudents) OVER (ORDER BY CourseID) AS RunningTotalStudents
FROM (
    SELECT c.CourseID, c.CourseName, COUNT(DISTINCT e.StudentID) AS EnrolledStudents
    FROM courses c
    INNER JOIN enrollments e ON c.CourseID = e.CourseID
    GROUP BY c.CourseID, c.CourseName
) AS course_counts
ORDER BY CourseID;

-- --------------------------------------------- 16. QUESTION ---------------------------------------------
SELECT s.StudentID,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    s.EnrollmentDate,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, s.EnrollmentDate, CURDATE()) > 4 THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel
FROM students s
ORDER BY s.EnrollmentDate, s.StudentID;
