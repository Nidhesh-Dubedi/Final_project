<div align="center">
 
# 🎓 University Course Management Database
 
### Relational SQL Project: Students, Courses, Instructors & Enrollments
 
A MySQL project that models a university's students, departments, courses, instructors, and course enrollments, with 16 queries covering joins, grouping, subqueries, window functions, and conditional logic.
 
</div>
 
---
 
## 📑 Table of Contents
 
- [Overview](#-overview)
- [Features](#-features)
- [Database Schema](#-database-schema)
- [Table Relationships](#-table-relationships)
- [Sample Data](#-sample-data)
- [Query Catalog](#-query-catalog)
- [Prerequisites](#-prerequisites)
- [Getting Started](#-getting-started)
- [Important Notes](#-important-notes)
- [SQL Concepts Covered](#-sql-concepts-covered)
- [Troubleshooting](#-troubleshooting)
- [Project Structure](#-project-structure)
- [Future Improvements](#-future-improvements)
- [Author](#-author)
 
---
 
## 📖 Overview
 
This project simulates the data layer of a university course management system. The script:
 
1. Drops and recreates the `UniversityCourseManagement` database
2. Creates five tables: `students`, `departments`, `courses`, `instructors`, and `enrollments`
3. Seeds each table with sample records
4. Runs **16 numbered queries** covering CRUD operations, joins, aggregation, subqueries, and analytics
 
| Detail | Value |
|---|---|
| **Database Name** | `UniversityCourseManagement` |
| **Environment** | MySQL 8.0+ / MySQL Workbench |
| **Tables** | `students`, `departments`, `courses`, `instructors`, `enrollments` |
| **Queries** | 16 |
 
---
 
## ✨ Features
 
- Five normalized tables with primary keys, foreign keys, `UNIQUE`, and `NOT NULL` constraints
- A **many-to-many relationship** between students and courses through the `enrollments` junction table
- A **composite unique key** (`StudentID`, `CourseID`) that prevents duplicate enrollments
- Course IDs that start at **101** using the `AUTO_INCREMENT = 101` table option
- Full **CRUD** demonstration: `SELECT`, `UPDATE`, and `DELETE`
- **Joins** (`INNER` and `LEFT`), **grouping** with `HAVING`, and **subqueries** (scalar, `IN`, and derived table)
- A **window function** for running totals and **`CASE`** logic for classification
- Date functions: `YEAR()`, `TIMESTAMPDIFF()`, `CURDATE()`
 
---
 
## 🧱 Database Schema
 
### 1. `students`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `StudentID` | `INT` | **PK**, `AUTO_INCREMENT` | → `enrollments.StudentID` | Unique student identifier |
| `FirstName` | `VARCHAR(20)` | `NOT NULL` | | Student first name |
| `LastName` | `VARCHAR(20)` | `NOT NULL` | | Student last name |
| `Email` | `VARCHAR(50)` | `NOT NULL`, **UNIQUE** | | Student email address |
| `BirthDate` | `DATE` | `NOT NULL` | | Date of birth |
| `EnrollmentDate` | `DATE` | `NOT NULL` | | Date the student joined the university |
 
### 2. `departments`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `DepartmentID` | `INT` | **PK**, `AUTO_INCREMENT` | → `courses.DepartmentID`, → `instructors.DepartmentID` | Unique department identifier |
| `DepartmentName` | `VARCHAR(50)` | `NOT NULL` | | Department name |
 
### 3. `courses`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `CourseID` | `INT` | **PK**, `AUTO_INCREMENT` (starts at 101) | → `enrollments.CourseID` | Unique course identifier |
| `CourseName` | `VARCHAR(30)` | `NOT NULL` | | Course name |
| `DepartmentID` | `INT` | **FK**, `NOT NULL` | ← `departments.DepartmentID` | Department offering the course |
| `Credit` | `INT` | `NOT NULL` | | Credit value of the course |
 
### 4. `instructors`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `InstructorID` | `INT` | **PK**, `AUTO_INCREMENT` | | Unique instructor identifier |
| `FirstName` | `VARCHAR(20)` | `NOT NULL` | | Instructor first name |
| `LastName` | `VARCHAR(20)` | `NOT NULL` | | Instructor last name |
| `Email` | `VARCHAR(50)` | `NOT NULL`, **UNIQUE** | | Instructor email address |
| `DepartmentID` | `INT` | **FK**, `NOT NULL` | ← `departments.DepartmentID` | Instructor's department |
| `Salary` | `INT` | `NOT NULL` | | Instructor salary |
 
### 5. `enrollments`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `EnrollmentsID` | `INT` | **PK**, `AUTO_INCREMENT` | | Unique enrollment identifier |
| `StudentID` | `INT` | **FK**, `NOT NULL` | ← `students.StudentID` | Enrolled student |
| `CourseID` | `INT` | **FK**, `NOT NULL` | ← `courses.CourseID` | Course the student enrolled in |
| `EnrollmentsDate` | `DATE` | `NOT NULL` | | Date of the enrollment |
 
> `enrollments` is a **junction table** linking students to courses. The composite unique key `uq_student_course (StudentID, CourseID)` means a student can enroll in a given course only once.
 
---
 
## 🔗 Table Relationships
 
| # | Parent Table | Primary Key (Parent) | Child Table | Foreign Key (Child) | Relationship |
|---|---|---|---|---|---|
| 1 | `departments` | `DepartmentID` | `courses` | `DepartmentID` | One department → many courses |
| 2 | `departments` | `DepartmentID` | `instructors` | `DepartmentID` | One department → many instructors |
| 3 | `students` | `StudentID` | `enrollments` | `StudentID` | One student → many enrollments |
| 4 | `courses` | `CourseID` | `enrollments` | `CourseID` | One course → many enrollments |
 
**Relationship diagram** (`A ----< B` means one A has many B)
 
```text
                 +----< courses -------< enrollments >------- students
 departments ----+                         (junction)
                 +----< instructors
```
 
---
 
## 🗃️ Sample Data
 
| Table | Records | Notes |
|---|---|---|
| `students` | 25 | Enrollment years 2022, 2023, and 2024 |
| `departments` | 8 | Computer Science, IT, AI & ML, BCA, MCA, Mathematics, Physics, Commerce |
| `courses` | 23 | IDs 101 to 123, spread across all eight departments |
| `instructors` | 9 | One or two instructors per department; Computer Science has two |
| `enrollments` | 26 | Machine Learning (`CourseID` 109) has the most enrollments, with 12 students |
 
**Things to know about the data:**
 
- Students 24 and 25 have no enrollments, which makes them useful for the `LEFT JOIN` in Query 11.
- No student is enrolled in both SQL and Data Structures, so Query 5 returns no rows with this data.
 
---
 
## 🧾 Query Catalog
 
| # | Topic | Technique | What It Does |
|---|---|---|---|
| 1 | CRUD operations | `SELECT`, `UPDATE`, `DELETE` | Views all tables, renames a department to `CS` and restores it, and deletes one enrollment (`EnrollmentsID = 9`) |
| 2 | Date filter | `WHERE`, `YEAR()` | Lists students who enrolled after 2022 |
| 3 | Department courses | `INNER JOIN`, `LIMIT` | Shows up to 5 courses offered by the Mathematics department |
| 4 | Popular courses | `LEFT JOIN`, `GROUP BY`, `HAVING` | Finds courses with more than 5 enrolled students |
| 5 | Both courses | `JOIN`, `IN`, `HAVING COUNT(DISTINCT)` | Finds students enrolled in both SQL and Data Structures |
| 6 | Either course | `JOIN`, `IN`, `DISTINCT` | Finds students enrolled in SQL or Data Structures |
| 7 | Average credits | `AVG()` | Calculates the average credit value across all courses |
| 8 | Top instructor | Subquery with `MAX()` | Finds the highest-paid Computer Science instructor |
| 9 | Students per department | Multi-table join, `COUNT(DISTINCT)` | Counts distinct enrolled students for each department |
| 10 | Enrollment list | `INNER JOIN` (3 tables) | Lists each student with their courses and enrollment dates |
| 11 | All students | `LEFT JOIN` (3 tables) | Lists every student, including those with no enrollments (shown with `NULL` course values) |
| 12 | Large courses | `IN` subquery, `HAVING` | Lists students in courses that have more than 10 enrolled students |
| 13 | Enrollment year | `YEAR()` | Extracts the enrollment year for each student |
| 14 | Instructor names | `CONCAT()` | Builds a full name for each instructor |
| 15 | Running total | `SUM() OVER`, derived table | Shows enrolled students per course with a running total by `CourseID` |
| 16 | Student level | `CASE`, `TIMESTAMPDIFF()` | Labels students `Senior` (more than 4 full years since enrollment) or `Junior` |
 
---
 
## 🧰 Prerequisites
 
- **MySQL Server 8.0 or higher** (required for the window function in Query 15)
- **MySQL Workbench**, or any MySQL CLI / GUI client such as DBeaver or VS Code SQLTools
 
---
 
## 🚀 Getting Started
 
### Option 1: MySQL Workbench (Recommended)
 
1. Open **MySQL Workbench** and connect to your local MySQL instance.
2. Open the script: **File → Open SQL Script…**
3. **Run everything:** click the ⚡ **Execute** button with nothing selected. This creates the database, tables, sample records, and runs all queries in order.
4. **Run a single query:** place your cursor inside one complete statement (through its `;`) and press `Ctrl + Shift + Enter` (Windows/Linux) or `Cmd + Shift + Enter` (macOS).
 
### Option 2: MySQL Command Line
 
```bash
mysql -u root -p < university_course_management.sql
```
 
### Reset the database
 
The script already starts with this line, so re-running the full script resets everything:
 
```sql
DROP DATABASE IF EXISTS UniversityCourseManagement;
```
 
---
 
## ⚠️ Important Notes
 
| Topic | Details |
|---|---|
| **The script drops the database** | The first line is `DROP DATABASE IF EXISTS UniversityCourseManagement;`. Running the full script deletes any existing database with that name, including your changes. |
| **Creation order** | Parent tables (`students`, `departments`) must exist before child tables. `courses` and `instructors` need `departments`, and `enrollments` needs both `students` and `courses`. |
| **Run Query 1 in order** | Query 1 renames department 1 to `CS` and then restores it to `Computer Science`. Queries 3 and 8 filter by department name, so run the restore step before them. |
| **Query 1 deletes a row** | It deletes `EnrollmentsID = 9` (student 9 in Machine Learning). This changes the results of later queries; for example, Machine Learning drops from 12 to 11 students, which still passes the thresholds in Queries 4 and 12. |
| **Query 5 returns no rows** | No student in the sample data is enrolled in both SQL and Data Structures. Add a matching enrollment to see results. |
| **Query 9 skips some departments** | It uses `INNER JOIN`, so only departments with at least one enrollment appear. |
| **Query 11 shows `NULL` values** | Students with no enrollments appear with `NULL` course and date columns. |
| **Query 16 depends on today's date** | It uses `CURDATE()`, so the Junior/Senior labels change over time. |
| **Similar column names** | `students.EnrollmentDate` is when a student joined the university. `enrollments.EnrollmentsDate` is when a student enrolled in a course. |
| **Sample dates are not validated** | Some course enrollment dates are earlier than the student's own enrollment date. No constraint checks this. |
| **Run complete statements** | Always execute a full statement through its ending `;`. Running a partial statement causes **Error 1064**. |
 
---
 
## 📚 SQL Concepts Covered
 
| Category | Concepts |
|---|---|
| **DDL** | `DROP DATABASE IF EXISTS`, `CREATE DATABASE`, `USE`, `CREATE TABLE`, `AUTO_INCREMENT`, `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, composite `UNIQUE KEY`, `NOT NULL` |
| **DML** | `INSERT INTO`, `UPDATE ... SET`, `DELETE FROM` |
| **Filtering** | `WHERE`, `IN`, `DISTINCT`, `LIMIT` |
| **Joins** | `INNER JOIN`, `LEFT JOIN`, multi-table joins |
| **Aggregation** | `COUNT()`, `COUNT(DISTINCT)`, `AVG()`, `MAX()`, `SUM()`, `GROUP BY`, `HAVING` |
| **Subqueries** | Scalar subquery, `IN` subquery, derived table in `FROM` |
| **Window Functions** | `SUM() OVER (ORDER BY ...)` |
| **Date Functions** | `YEAR()`, `TIMESTAMPDIFF()`, `CURDATE()` |
| **String Functions** | `CONCAT()` |
| **Conditional Logic** | `CASE WHEN ... THEN ... ELSE ... END` |
 
---
 
## 🛠️ Troubleshooting
 
| Error | Cause | Fix |
|---|---|---|
| **1064** – Syntax error | Running only part of a query, a missing semicolon, or using a window function on MySQL older than 8.0 | Run the full statement, and check your version with `SELECT VERSION();` |
| **1046** – No database selected | `USE UniversityCourseManagement;` was not run | Run `USE UniversityCourseManagement;` before other statements |
| **1452** – Foreign key constraint fails | A row references a `DepartmentID`, `StudentID`, or `CourseID` that does not exist in the parent table | Check IDs with `SELECT CourseID FROM courses;` before inserting |
| **1062** – Duplicate entry | A duplicate `Email`, or the same student-course pair inserted twice into `enrollments` | Use a unique email, or remove the repeated `(StudentID, CourseID)` pair |
| **1055** – `ONLY_FULL_GROUP_BY` violation | Selecting ungrouped columns alongside aggregates | Add all non-aggregated columns to `GROUP BY` |
| **1406** – Data too long for column | A value exceeds the column length, such as `CourseName` (30 characters) | Shorten the value or increase the column size |
 
---
 
## 📁 Project Structure
 
```text
.
├── university_course_management.sql    # Schema, sample data, and all 16 queries
└── README.md                           # Project documentation
```
 
---
 
## 🔮 Future Improvements
 
- Add a `grade` column to `enrollments` and queries for GPA and pass rates
- Link instructors to the courses they teach with a `courses.InstructorID` column
- Add a check so a course enrollment date cannot be earlier than the student's enrollment date
- Add `GROUP BY` reports, such as average salary per department
- Add a `PARTITION BY` window query, for example ranking courses within each department
- Add indexes on `enrollments.StudentID` and `enrollments.CourseID`
- Add `ON DELETE` / `ON UPDATE` rules to the foreign keys
 
---
 
## 👨‍💻 Author
 
**Nidhesh Dubedi**
 
If you found this project helpful, consider giving it a ⭐ on GitHub!
 
