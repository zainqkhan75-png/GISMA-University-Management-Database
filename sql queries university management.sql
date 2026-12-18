USE gisma_university_management;

-- ==========================================
-- SECTION 1: BASIC SELECT QUERIES
-- ==========================================

-- Query 1:
-- Display the first name, last name and email
-- of all students.

SELECT first_name, last_name, email
FROM Students;


-- Query 2:
-- Display the names and office phone numbers
-- of all university departments.

SELECT department_name, office_phone
FROM Departments;


-- Query 3:
-- Display all courses with their course codes
-- and credit values.

SELECT course_name, course_code, credits
FROM Courses;


-- ==========================================
-- SECTION 2: FILTERING DATA (WHERE)
-- ==========================================

-- Query 4:
-- Find all students enrolled in the
-- Data Science degree programme.

SELECT *
FROM Students
WHERE degree_program = 'Data Science';


-- Query 5:
-- Find students whose current study year
-- is greater than 1.

SELECT *
FROM Students
WHERE study_year > 1;


-- Query 6:
-- Display all courses that have 5 credits.

SELECT *
FROM Courses
WHERE credits = 5;


-- Query 7:
-- Find students who have an active status
-- and are studying in year 1.

SELECT *
FROM Students
WHERE student_status = 'Active'
AND study_year = 1;


-- Query 8:
-- Find courses belonging to either
-- the Computer Science or Data Science departments.

SELECT *
FROM Courses
WHERE department_id = 1
OR department_id = 2;


-- Query 9:
-- Display all enrolments with a Pass grade.

SELECT *
FROM Enrollments
WHERE grade = 'Pass';


-- Query 10:
-- Find all courses with credit values
-- between 3 and 6.

SELECT *
FROM Courses
WHERE credits BETWEEN 3 AND 6;


-- Query 11:
-- Find students whose first names begin with A.

SELECT *
FROM Students
WHERE first_name LIKE 'A%';


-- Query 12:
-- Display all enrolments from the Summer semester.

SELECT *
FROM Enrollments
WHERE semester = 'Summer';


-- ==========================================
-- SECTION 3: SORTING DATA (ORDER BY)
-- ==========================================

-- Query 13:
-- Display all students ordered alphabetically
-- by their last names.

SELECT *
FROM Students
ORDER BY last_name ASC;


-- Query 14:
-- Display all courses starting with the
-- highest credit value.

SELECT *
FROM Courses
ORDER BY credits DESC;


-- Query 15:
-- Sort students by their degree programme
-- and then by their first name.

SELECT *
FROM Students
ORDER BY degree_program ASC, first_name ASC;


-- ==========================================
-- SECTION 4: AGGREGATE FUNCTIONS
-- ==========================================

-- Query 16:
-- Calculate the average number of credits
-- offered across all courses.

SELECT AVG(credits) AS average_credits
FROM Courses;


-- Query 17:
-- Find the highest credit value assigned
-- to any course.

SELECT MAX(credits) AS highest_credits
FROM Courses;


-- Query 18:
-- Find the lowest credit value assigned
-- to any course.

SELECT MIN(credits) AS lowest_credits
FROM Courses;


-- Query 19:
-- Calculate the total number of credits
-- offered by all courses.

SELECT SUM(credits) AS total_credits
FROM Courses;


-- ==========================================
-- SECTION 5: GROUPING DATA
-- ==========================================

-- Query 20:
-- Calculate the total course credits
-- offered by each department.

SELECT department_id, SUM(credits) AS total_credits
FROM Courses
GROUP BY department_id;


-- Query 21:
-- Calculate the average course credits
-- for each department.

SELECT department_id, AVG(credits) AS average_credits
FROM Courses
GROUP BY department_id;


-- Query 22:
-- Find the highest credit value
-- in each department.

SELECT department_id, MAX(credits) AS highest_credits
FROM Courses
GROUP BY department_id;


-- Query 23:
-- Find the lowest credit value
-- in each department.

SELECT department_id, MIN(credits) AS lowest_credits
FROM Courses
GROUP BY department_id;


-- ==========================================
-- SECTION 6: GROUP FILTERING (HAVING)
-- ==========================================

-- Query 24:
-- Display departments whose total course
-- credits are greater than 10.

SELECT department_id, SUM(credits) AS total_credits
FROM Courses
GROUP BY department_id
HAVING SUM(credits) > 10;


-- Query 25:
-- Display departments whose average
-- course credits are greater than 4.

SELECT department_id, AVG(credits) AS average_credits
FROM Courses
GROUP BY department_id
HAVING AVG(credits) > 4;


-- ==========================================
-- SECTION 7: INNER JOIN
-- ==========================================

-- Query 26:
-- Display each course alongside the name
-- of its assigned instructor.

SELECT Courses.course_name,
       Instructors.first_name,
       Instructors.last_name
FROM Courses
INNER JOIN Instructors
ON Courses.instructor_id = Instructors.instructor_id;


-- Query 27:
-- Display student names together with
-- the courses they are enrolled in.

SELECT Students.first_name,
       Students.last_name,
       Courses.course_name
FROM Students
INNER JOIN Enrollments
ON Students.student_id = Enrollments.student_id
INNER JOIN Courses
ON Enrollments.course_id = Courses.course_id;


-- Query 28:
-- Display department names alongside
-- their available courses.

SELECT Departments.department_name,
       Courses.course_name,
       Courses.course_code
FROM Departments
INNER JOIN Courses
ON Departments.department_id = Courses.department_id;


-- ==========================================
-- SECTION 8: LEFT JOIN AND RIGHT JOIN
-- ==========================================

-- Query 29:
-- Display every student and their enrolment
-- details, including students without enrolments.

SELECT Students.first_name,
       Students.last_name,
       Enrollments.course_id,
       Enrollments.grade
FROM Students
LEFT JOIN Enrollments
ON Students.student_id = Enrollments.student_id;


-- Query 30:
-- Display every instructor and their assigned
-- courses, including instructors without courses.

SELECT Instructors.first_name,
       Instructors.last_name,
       Courses.course_name
FROM Courses
RIGHT JOIN Instructors
ON Courses.instructor_id = Instructors.instructor_id;
