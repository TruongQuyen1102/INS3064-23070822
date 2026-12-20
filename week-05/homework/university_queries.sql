-- ============================================================================
-- Name: Truong My Quyen
-- Student ID: 23070822
-- Assignment: Week 05 - Homework 05: University Database Queries
-- Date: 2026-12-20
-- ============================================================================

USE university_db;

/*
 * Query 1: List All Students (Basic SELECT)
 * Description: Retrieves all columns for every student in the students table.
 * Expected Output: All 6 student records with their ID, code, name, email, gender, GPA, department, and enrollment date.
 */
SELECT
    id,
    student_code,
    first_name,
    last_name,
    email,
    gender,
    gpa,
    department_id,
    enrolled_date
FROM students;
/*
 * +----+--------------+------------+------------+---------------------+--------+------+---------------+---------------+
 * | id | student_code | first_name | last_name  | email               | gender | gpa  | department_id | enrolled_date |
 * +----+--------------+------------+------------+---------------------+--------+------+---------------+---------------+
 * |  1 | 22070001     | An         | Nguyen Van | an.nv@vnu.edu.vn    | Male   | 3.55 |             1 | 2022-09-05    |
 * |  2 | 22070002     | Bich       | Tran Thi   | bich.tt@vnu.edu.vn  | Female | 3.82 |             1 | 2022-09-05    |
 * |  3 | 22070003     | Cuong      | Le Hoang   | cuong.lh@vnu.edu.vn | Male   | 2.90 |             2 | 2022-09-05    |
 * |  4 | 22070004     | Dung       | Pham Minh  | dung.pm@vnu.edu.vn  | Female | 3.25 |             3 | 2022-09-06    |
 * |  5 | 22070005     | Ha         | Hoang Thu  | ha.ht@vnu.edu.vn    | Female | 3.68 |             2 | 2023-09-04    |
 * |  6 | 22070006     | Huy        | Vu Quang   | huy.vq@vnu.edu.vn   | Male   | 2.75 |             4 | 2023-09-04    |
 * +----+--------------+------------+------------+---------------------+--------+------+---------------+---------------+
 * (6 rows)
 */

/*
 * Query 2: High-Achieving Students (WHERE with comparison)
 * Description: Filters students whose GPA is strictly greater than 3.00.
 * Expected Output: 4 students with GPA > 3.00.
 */
SELECT
    student_code,
    CONCAT(first_name, ' ', last_name) AS full_name,
    gpa
FROM students
WHERE gpa > 3.00;
/*
 * +--------------+-----------------+------+
 * | student_code | full_name       | gpa  |
 * +--------------+-----------------+------+
 * | 22070001     | An Nguyen Van   | 3.55 |
 * | 22070002     | Bich Tran Thi   | 3.82 |
 * | 22070004     | Dung Pham Minh  | 3.25 |
 * | 22070005     | Ha Hoang Thu    | 3.68 |
 * +--------------+-----------------+------+
 * (4 rows)
 */

/*
 * Query 3: Specific Department Courses with High Credits (WHERE with AND/OR)
 * Description: Finds courses in department 1 (IS) or department 2 (CS) that carry at least 3 credits.
 * Expected Output: 5 courses from IS and CS with credits >= 3.
 */
SELECT
    course_code,
    title,
    credits,
    department_id
FROM courses
WHERE (department_id = 1 OR department_id = 2)
  AND credits >= 3;
/*
 * +-------------+---------------------------------------+---------+---------------+
 * | course_code | title                                 | credits | department_id |
 * +-------------+---------------------------------------+---------+---------------+
 * | INS3064     | Multimedia Design and Web Development |       3 |             1 |
 * | INS2010     | Introduction to Information Systems   |       3 |             1 |
 * | INS3045     | Database Management Systems           |       3 |             1 |
 * | CSC1001     | Introduction to Programming           |       3 |             2 |
 * | CSC2020     | Data Structures and Algorithms        |       4 |             2 |
 * +-------------+---------------------------------------+---------+---------------+
 * (5 rows)
 */

/*
 * Query 4: Students Sorted by GPA Descending (ORDER BY)
 * Description: Lists all students ordered from highest GPA to lowest GPA, then by last name ascending.
 * Expected Output: 6 students ranked by GPA descending.
 */
SELECT
    student_code,
    CONCAT(last_name, ' ', first_name) AS student_name,
    gpa
FROM students
ORDER BY gpa DESC, last_name ASC;
/*
 * +--------------+-----------------+------+
 * | student_code | student_name    | gpa  |
 * +--------------+-----------------+------+
 * | 22070002     | Tran Thi Bich   | 3.82 |
 * | 22070005     | Hoang Thu Ha    | 3.68 |
 * | 22070001     | Nguyen Van An   | 3.55 |
 * | 22070004     | Pham Minh Dung  | 3.25 |
 * | 22070003     | Le Hoang Cuong  | 2.90 |
 * | 22070006     | Vu Quang Huy    | 2.75 |
 * +--------------+-----------------+------+
 * (6 rows)
 */

/*
 * Query 5: Top 3 Highest-Graded Enrollments (LIMIT)
 * Description: Returns the top 3 completed enrollments with the highest grades.
 * Expected Output: Top 3 enrollment rows ordered by grade descending.
 */
SELECT
    id AS enrollment_id,
    student_id,
    course_id,
    grade
FROM enrollments
WHERE grade IS NOT NULL
ORDER BY grade DESC
LIMIT 3;
/*
 * +---------------+------------+-----------+-------+
 * | enrollment_id | student_id | course_id | grade |
 * +---------------+------------+-----------+-------+
 * |             5 |          2 |         1 |  4.00 |
 * |             6 |          2 |         3 |  3.90 |
 * |             1 |          1 |         1 |  3.80 |
 * +---------------+------------+-----------+-------+
 * (3 rows)
 */

/*
 * Query 6: Search Introductory Courses (LIKE)
 * Description: Finds all courses whose title contains the word 'Introduction'.
 * Expected Output: 2 courses matching '%Introduction%'.
 */
SELECT
    course_code,
    title,
    credits
FROM courses
WHERE title LIKE '%Introduction%';
/*
 * +-------------+-------------------------------------+---------+
 * | course_code | title                               | credits |
 * +-------------+-------------------------------------+---------+
 * | INS2010     | Introduction to Information Systems |       3 |
 * | CSC1001     | Introduction to Programming         |       3 |
 * +-------------+-------------------------------------+---------+
 * (2 rows)
 */

/*
 * Query 7: Total Credits and Course Count (Aggregate COUNT & SUM)
 * Description: Calculates the total number of courses and the sum of all course credits offered.
 * Expected Output: A single summary row with 7 courses and 22 total credits.
 */
SELECT
    COUNT(*) AS total_courses,
    SUM(credits) AS total_credits
FROM courses;
/*
 * +---------------+---------------+
 * | total_courses | total_credits |
 * +---------------+---------------+
 * |             7 |            22 |
 * +---------------+---------------+
 * (1 row)
 */

/*
 * Query 8: Departments with More Than 1 Course (GROUP BY + HAVING)
 * Description: Groups courses by department and returns only departments offering more than 1 course.
 * Expected Output: Information Systems (3 courses) and Computer Science (2 courses).
 */
SELECT
    d.name AS department_name,
    COUNT(c.id) AS course_count,
    SUM(c.credits) AS total_credits
FROM departments d
JOIN courses c ON d.id = c.department_id
GROUP BY d.id, d.name
HAVING COUNT(c.id) > 1;
/*
 * +---------------------+--------------+---------------+
 * | department_name     | course_count | total_credits |
 * +---------------------+--------------+---------------+
 * | Information Systems |            3 |             9 |
 * | Computer Science    |            2 |             7 |
 * +---------------------+--------------+---------------+
 * (2 rows)
 */

/*
 * Query 9: Courses with Instructor Names (JOIN - Two Tables)
 * Description: Joins courses and instructors to display each course code, title, and assigned instructor's full name.
 * Expected Output: 7 courses with their corresponding instructor names.
 */
SELECT
    c.course_code,
    c.title AS course_title,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.id
ORDER BY c.course_code ASC;
/*
 * +-------------+---------------------------------------+-----------------+
 * | course_code | course_title                          | instructor_name |
 * +-------------+---------------------------------------+-----------------+
 * | BUS1010     | Principles of Management              | Minh Tran       |
 * | CSC1001     | Introduction to Programming           | Tuan Nguyen     |
 * | CSC2020     | Data Structures and Algorithms        | Tuan Nguyen     |
 * | FIN2005     | Corporate Finance                     | Huong Pham      |
 * | INS2010     | Introduction to Information Systems   | Lan Nguyen      |
 * | INS3045     | Database Management Systems           | Hieu Ta Chi     |
 * | INS3064     | Multimedia Design and Web Development | Hieu Ta Chi     |
 * +-------------+---------------------------------------+-----------------+
 * (7 rows)
 */

/*
 * Query 10: Complete Enrollment Transcript (JOIN - Four Tables)
 * Description: Joins enrollments, students, courses, and semesters to display a full enrollment record.
 * Expected Output: 12 enrollment rows with student name, course title, semester name, status, and grade.
 */
SELECT
    s.student_code,
    CONCAT(s.last_name, ' ', s.first_name) AS student_name,
    c.course_code,
    c.title AS course_title,
    sem.name AS semester_name,
    e.status,
    e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
JOIN semesters sem ON e.semester_id = sem.id
ORDER BY sem.start_date DESC, s.student_code ASC;
/*
 * +--------------+-----------------+-------------+---------------------------------------+-------------+-----------+-------+
 * | student_code | student_name    | course_code | course_title                          | semester_name | status  | grade |
 * +--------------+-----------------+-------------+---------------------------------------+-------------+-----------+-------+
 * | 22070001     | Nguyen Van An   | INS3064     | Multimedia Design and Web Development | Fall 2026   | completed |  3.80 |
 * | 22070001     | Nguyen Van An   | INS3045     | Database Management Systems           | Fall 2026   | completed |  3.70 |
 * | 22070002     | Tran Thi Bich   | INS3064     | Multimedia Design and Web Development | Fall 2026   | completed |  4.00 |
 * | 22070002     | Tran Thi Bich   | INS3045     | Database Management Systems           | Fall 2026   | completed |  3.90 |
 * | 22070005     | Hoang Thu Ha    | INS3064     | Multimedia Design and Web Development | Fall 2026   | enrolled  |  NULL |
 * | 22070006     | Vu Quang Huy    | FIN2005     | Corporate Finance                     | Fall 2026   | enrolled  |  NULL |
 * | 22070001     | Nguyen Van An   | INS2010     | Introduction to Information Systems   | Fall 2025   | completed |  3.50 |
 * | 22070002     | Tran Thi Bich   | CSC2020     | Data Structures and Algorithms        | Fall 2025   | completed |  3.70 |
 * | 22070004     | Pham Minh Dung  | BUS1010     | Principles of Management              | Fall 2025   | completed |  3.30 |
 * | 22070003     | Le Hoang Cuong  | CSC2020     | Data Structures and Algorithms        | Spring 2025 | completed |  2.80 |
 * | 22070001     | Nguyen Van An   | CSC1001     | Introduction to Programming           | Fall 2024   | completed |  3.40 |
 * | 22070003     | Le Hoang Cuong  | CSC1001     | Introduction to Programming           | Fall 2024   | completed |  3.10 |
 * +--------------+-----------------+-------------+---------------------------------------+-------------+-----------+-------+
 * (12 rows)
 */
