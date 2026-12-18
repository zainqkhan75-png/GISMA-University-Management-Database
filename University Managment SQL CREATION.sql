CREATE DATABASE IF NOT EXISTS gisma_university_management;
USE gisma_university_management;

-- ==========================================
-- 1. DEPARTMENTS TABLE
-- ==========================================
CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    building VARCHAR(100) NOT NULL,
    office_phone VARCHAR(20) NOT NULL
);

INSERT INTO Departments (department_id, department_name, building, office_phone) VALUES
(1, 'Computer Science', 'Main Building', '0301234501'),
(2, 'Data Science and Artificial Intelligence', 'Technology Building', '0301234502'),
(3, 'Business and Digital Transformation', 'Business Building', '0301234503'),
(4, 'Mathematics and Quantitative Studies', 'Main Building', '0301234504');

-- ==========================================
-- 2. INSTRUCTORS TABLE
-- ==========================================
CREATE TABLE Instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    hire_date VARCHAR(15) NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Instructors (instructor_id, first_name, last_name, email, department_id, hire_date) VALUES
(1, 'Daniel', 'Whitmore', 'daniel.whitmore@gisma.example', 1, '03/15/2021'),
(2, 'Priya', 'Nair', 'priya.nair@gisma.example', 1, '06/10/2022'),
(3, 'Jonathan', 'Reeves', 'jonathan.reeves@gisma.example', 2, '09/01/2020'),
(4, 'Elena', 'Fischer', 'elena.fischer@gisma.example', 2, '01/20/2023'),
(5, 'Marcus', 'Bennett', 'marcus.bennett@gisma.example', 3, '11/05/2019'),
(6, 'Amira', 'Hassan', 'amira.hassan@gisma.example', 3, '02/14/2022'),
(7, 'Thomas', 'Keller', 'thomas.keller@gisma.example', 4, '08/23/2021');

-- ==========================================
-- 3. STUDENTS TABLE
-- ==========================================
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    date_of_birth VARCHAR(15) NOT NULL,
    enrollment_year INT NOT NULL,
    degree_program VARCHAR(100) NOT NULL,
    study_year INT NOT NULL,
    student_status VARCHAR(20) NOT NULL
);

INSERT INTO Students (student_id, first_name, last_name, email, date_of_birth, enrollment_year, degree_program, study_year, student_status) VALUES
(1, 'Oliver', 'Harrington', 'oliver.harrington@student.example', '05/12/2004', 2024, 'BSc Computer Science', 3, 'Active'),
(2, 'Amelia', 'Carter', 'amelia.carter@student.example', '02/18/2005', 2025, 'BSc Data Science, AI and Digital Business', 2, 'Active'),
(3, 'Ethan', 'Mitchell', 'ethan.mitchell@student.example', '09/23/2004', 2024, 'BSc Computer Science', 3, 'Active'),
(4, 'Sofia', 'Andersen', 'sofia.andersen@student.example', '07/14/2005', 2025, 'BSc Data Science, AI and Digital Business', 2, 'Active'),
(5, 'Noah', 'Richardson', 'noah.richardson@student.example', '12/02/2003', 2024, 'BSc Business and Digital Transformation', 3, 'Active'),
(6, 'Isabella', 'Morgan', 'isabella.morgan@student.example', '04/27/2005', 2025, 'BSc Computer Science', 2, 'Active'),
(7, 'Lucas', 'Thompson', 'lucas.thompson@student.example', '11/16/2004', 2024, 'BSc Data Science, AI and Digital Business', 3, 'Active'),
(8, 'Maya', 'Patel', 'maya.patel@student.example', '08/09/2005', 2025, 'BSc Data Science, AI and Digital Business', 2, 'Active'),
(9, 'Alexander', 'Brooks', 'alexander.brooks@student.example', '03/21/2004', 2024, 'BSc Computer Science', 3, 'Active'),
(10, 'Chloe', 'Williams', 'chloe.williams@student.example', '01/30/2005', 2025, 'BSc Business and Digital Transformation', 2, 'Active'),
(11, 'Gabriel', 'Foster', 'gabriel.foster@student.example', '06/11/2004', 2024, 'BSc Computer Science', 3, 'Active'),
(12, 'Hannah', 'Schneider', 'hannah.schneider@student.example', '10/05/2005', 2025, 'BSc Data Science, AI and Digital Business', 2, 'Active'),
(13, 'Yusuf', 'Demir', 'yusuf.demir@student.example', '02/14/2004', 2024, 'BSc Computer Science', 3, 'Active'),
(14, 'Emily', 'Robinson', 'emily.robinson@student.example', '09/19/2005', 2025, 'BSc Business and Digital Transformation', 2, 'Active'),
(15, 'Sebastian', 'Weber', 'sebastian.weber@student.example', '07/25/2004', 2024, 'BSc Data Science, AI and Digital Business', 3, 'Active'),
(16, 'Layla', 'Rahman', 'layla.rahman@student.example', '12/08/2005', 2025, 'BSc Computer Science', 2, 'Active');

-- ==========================================
-- 4. COURSES TABLE
-- ==========================================
CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    credits INT NOT NULL,
    department_id INT NOT NULL,
    instructor_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

INSERT INTO Courses (course_id, course_name, course_code, credits, department_id, instructor_id) VALUES
(1, 'Programming Fundamentals', 'CS101', 6, 1, 1),
(2, 'Introduction to Computer Science', 'CS102', 6, 1, 2),
(3, 'Database Management Systems', 'CS201', 6, 1, 1),
(4, 'Web Development', 'CS202', 6, 1, 2),
(5, 'Introduction to Data Science', 'DS101', 6, 2, 3),
(6, 'Mathematics for Computing', 'MA101', 5, 4, 7),
(7, 'Business Fundamentals', 'BU101', 5, 3, 5),
(8, 'Artificial Intelligence Fundamentals', 'AI201', 6, 2, 4),
(9, 'Digital Business Models', 'BU202', 5, 3, 6),
(10, 'Statistics for Data Analysis', 'DS202', 5, 2, 3);

-- ==========================================
-- 5. ENROLLMENTS TABLE
-- ==========================================
CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester VARCHAR(20) NOT NULL,
    academic_year VARCHAR(15) NOT NULL,
    enrollment_date VARCHAR(15) NOT NULL,
    grade VARCHAR(10) NULL,
    enrollment_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Enrollments (enrollment_id, student_id, course_id, semester, academic_year, enrollment_date, grade, enrollment_status) VALUES
(1, 1, 1, 'Winter', '2024/2025', '10/01/2024', 'Pass', 'Completed'),
(2, 1, 2, 'Winter', '2024/2025', '10/03/2024', 'Pass', 'Completed'),
(3, 1, 3, 'Summer', '2025/2026', '04/02/2025', 'Pass', 'Completed'),
(4, 2, 1, 'Winter', '2025/2026', '10/01/2025', 'Pass', 'Completed'),
(5, 2, 5, 'Winter', '2025/2026', '10/03/2025', 'Fail', 'Completed'),
(6, 2, 8, 'Summer', '2026/2027', '03/01/2027', NULL, 'Enrolled'),
(7, 3, 1, 'Winter', '2024/2025', '10/02/2024', 'Fail', 'Completed'),
(8, 3, 4, 'Summer', '2025/2026', '04/03/2025', 'Pass', 'Completed'),
(9, 3, 6, 'Winter', '2025/2026', '10/05/2025', 'Pass', 'Completed'),
(10, 4, 2, 'Winter', '2025/2026', '10/02/2025', 'Pass', 'Completed'),
(11, 4, 5, 'Summer', '2025/2026', '04/01/2026', 'Pass', 'Completed'),
(12, 5, 7, 'Winter', '2024/2025', '10/04/2024', 'Pass', 'Completed'),
(13, 5, 9, 'Summer', '2025/2026', '04/05/2025', 'Pass', 'Completed'),
(14, 5, 6, 'Winter', '2025/2026', '10/06/2025', 'Fail', 'Completed'),
(15, 6, 1, 'Winter', '2025/2026', '10/04/2025', 'Pass', 'Completed'),
(16, 6, 3, 'Summer', '2025/2026', '04/02/2026', 'Pass', 'Completed'),
(17, 6, 4, 'Winter', '2026/2027', '10/03/2026', NULL, 'Enrolled'),
(18, 7, 5, 'Winter', '2024/2025', '10/05/2024', 'Pass', 'Completed'),
(19, 7, 8, 'Summer', '2025/2026', '04/06/2025', 'Pass', 'Completed'),
(20, 7, 10, 'Winter', '2025/2026', '10/07/2025', 'Pass', 'Completed'),
(21, 8, 5, 'Winter', '2025/2026', '10/06/2025', 'Fail', 'Completed'),
(22, 8, 10, 'Summer', '2026/2027', '03/02/2027', NULL, 'Enrolled'),
(23, 9, 2, 'Winter', '2024/2025', '10/07/2024', 'Pass', 'Completed'),
(24, 9, 3, 'Summer', '2025/2026', '04/07/2025', 'Pass', 'Completed'),
(25, 10, 7, 'Winter', '2025/2026', '10/08/2025', 'Pass', 'Completed'),
(26, 10, 9, 'Summer', '2026/2027', '03/03/2027', NULL, 'Enrolled'),
(27, 11, 1, 'Winter', '2024/2025', '10/09/2024', 'Pass', 'Completed'),
(28, 11, 4, 'Summer', '2025/2026', '04/08/2025', 'Fail', 'Completed'),
(29, 12, 5, 'Winter', '2025/2026', '10/09/2025', 'Pass', 'Completed'),
(30, 12, 8, 'Summer', '2026/2027', '03/04/2027', NULL, 'Enrolled'),
(31, 13, 2, 'Winter', '2024/2025', '10/10/2024', 'Pass', 'Completed'),
(32, 13, 6, 'Summer', '2025/2026', '04/09/2025', 'Pass', 'Completed'),
(33, 14, 7, 'Winter', '2025/2026', '10/10/2025', 'Fail', 'Completed'),
(34, 14, 9, 'Summer', '2026/2027', '03/05/2027', NULL, 'Enrolled'),
(35, 15, 5, 'Winter', '2024/2025', '10/11/2024', 'Pass', 'Completed'),
(36, 15, 10, 'Summer', '2025/2026', '04/10/2025', 'Pass', 'Completed'),
(37, 16, 1, 'Winter', '2025/2026', '10/11/2025', 'Pass', 'Completed'),
(38, 16, 3, 'Summer', '2026/2027', '03/06/2027', NULL, 'Enrolled');



