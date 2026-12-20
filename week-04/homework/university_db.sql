-- ============================================================================
-- Name: Truong My Quyen
-- Student ID: 23070822
-- Assignment: Week 04 - Homework 04: University Course Registration Database
-- Date: 2026-12-20
-- ============================================================================

DROP DATABASE IF EXISTS university_db;
CREATE DATABASE university_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE university_db;

-- Drop tables in reverse dependency order for idempotency
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS semesters;
DROP TABLE IF EXISTS departments;

-- 1. Academic departments
CREATE TABLE departments (
    id INT AUTO_INCREMENT PRIMARY KEY,                         -- Surrogate PK
    code VARCHAR(10) NOT NULL UNIQUE,                          -- Short department code (e.g., CS, IS)
    name VARCHAR(100) NOT NULL UNIQUE,                         -- Official department name
    office_location VARCHAR(100),                              -- Building/room location
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP              -- Creation timestamp
) ENGINE=InnoDB;

-- 2. Academic semesters
CREATE TABLE semesters (
    id INT AUTO_INCREMENT PRIMARY KEY,                         -- Surrogate PK
    name VARCHAR(50) NOT NULL UNIQUE,                          -- e.g., 'Fall 2025'
    start_date DATE NOT NULL,                                  -- Semester start date
    end_date DATE NOT NULL,                                    -- Semester end date
    is_active TINYINT(1) NOT NULL DEFAULT 0                    -- Active semester flag
) ENGINE=InnoDB;

-- 3. Instructors belonging to a department
CREATE TABLE instructors (
    id INT AUTO_INCREMENT PRIMARY KEY,                         -- Surrogate PK
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,                        -- Unique university email
    department_id INT NOT NULL,                                -- FK to departments
    hire_date DATE NOT NULL,
    CONSTRAINT fk_instructor_department
        FOREIGN KEY (department_id) REFERENCES departments(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 4. Students enrolled in a major department
CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,                         -- Surrogate PK
    student_code VARCHAR(20) NOT NULL UNIQUE,                  -- Unique student ID code
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,                        -- Unique student email
    gender ENUM('Male', 'Female', 'Other') NOT NULL,           -- Fixed gender values
    gpa DECIMAL(3, 2) NOT NULL DEFAULT 0.00                    -- GPA on 4.00 scale
        CHECK (gpa >= 0.00 AND gpa <= 4.00),
    department_id INT NOT NULL,                                -- FK to major department
    enrolled_date DATE NOT NULL,
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id) REFERENCES departments(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Courses offered by a department and taught by an instructor
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,                         -- Surrogate PK
    course_code VARCHAR(15) NOT NULL UNIQUE,                   -- e.g., 'INS3064'
    title VARCHAR(150) NOT NULL,
    description TEXT,
    credits INT NOT NULL DEFAULT 3 CHECK (credits BETWEEN 1 AND 6),
    department_id INT NOT NULL,                                -- FK to departments
    instructor_id INT NULL,                                    -- FK to instructors
    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id) REFERENCES departments(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_course_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructors(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 6. Junction table linking students, courses, and semesters
CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,                         -- Surrogate PK
    student_id INT NOT NULL,                                   -- FK to students
    course_id INT NOT NULL,                                    -- FK to courses
    semester_id INT NOT NULL,                                  -- FK to semesters
    enrolled_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    grade DECIMAL(3, 2) NULL                                   -- Optional grade (0.00 - 4.00)
        CHECK (grade IS NULL OR (grade >= 0.00 AND grade <= 4.00)),
    status ENUM('enrolled', 'completed', 'dropped') NOT NULL DEFAULT 'enrolled',
    UNIQUE KEY unique_enrollment (student_id, course_id, semester_id),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id) REFERENCES students(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_enroll_course
        FOREIGN KEY (course_id) REFERENCES courses(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_enroll_semester
        FOREIGN KEY (semester_id) REFERENCES semesters(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ============================================================================
-- Seed Data
-- ============================================================================

INSERT INTO departments (code, name, office_location) VALUES
('IS',  'Information Systems', 'Building C, Room 301'),
('CS',  'Computer Science', 'Building C, Room 205'),
('BA',  'Business Administration', 'Building A, Room 102'),
('FIN', 'Finance and Banking', 'Building B, Room 210'),
('ENG', 'English Language', 'Building D, Room 108');

INSERT INTO semesters (name, start_date, end_date, is_active) VALUES
('Fall 2024',   '2024-09-02', '2024-12-20', 0),
('Spring 2025', '2025-02-10', '2025-05-30', 0),
('Summer 2025', '2025-06-15', '2025-08-10', 0),
('Fall 2025',   '2025-09-01', '2025-12-19', 0),
('Fall 2026',   '2026-09-07', '2026-12-25', 1);

INSERT INTO instructors (first_name, last_name, email, department_id, hire_date) VALUES
('Hieu',  'Ta Chi',    'hieutc@vnu.edu.vn',   1, '2018-09-01'),
('Tuan',  'Nguyen',    'tuann@vnu.edu.vn',    2, '2019-02-15'),
('Lan',   'Nguyen',    'lann@vnu.edu.vn',     1, '2020-08-20'),
('Minh',  'Tran',      'minht@vnu.edu.vn',    3, '2017-03-10'),
('Huong', 'Pham',      'huongp@vnu.edu.vn',   4, '2021-01-12');

INSERT INTO students (student_code, first_name, last_name, email, gender, gpa, department_id, enrolled_date) VALUES
('22070001', 'An',    'Nguyen Van',  'an.nv@vnu.edu.vn',    'Male',   3.55, 1, '2022-09-05'),
('22070002', 'Bich',  'Tran Thi',    'bich.tt@vnu.edu.vn',  'Female', 3.82, 1, '2022-09-05'),
('22070003', 'Cuong', 'Le Hoang',    'cuong.lh@vnu.edu.vn', 'Male',   2.90, 2, '2022-09-05'),
('22070004', 'Dung',  'Pham Minh',   'dung.pm@vnu.edu.vn',  'Female', 3.25, 3, '2022-09-06'),
('22070005', 'Ha',    'Hoang Thu',   'ha.ht@vnu.edu.vn',    'Female', 3.68, 2, '2023-09-04'),
('22070006', 'Huy',   'Vu Quang',    'huy.vq@vnu.edu.vn',   'Male',   2.75, 4, '2023-09-04');

INSERT INTO courses (course_code, title, description, credits, department_id, instructor_id) VALUES
('INS3064', 'Multimedia Design and Web Development', 'PHP, MySQL, HTML5, CSS3, and jQuery', 3, 1, 1),
('INS2010', 'Introduction to Information Systems', 'Foundations of enterprise IS', 3, 1, 3),
('INS3045', 'Database Management Systems', 'Relational modeling, SQL, and normalization', 3, 1, 1),
('CSC1001', 'Introduction to Programming', 'Problem solving with Python and C', 3, 2, 2),
('CSC2020', 'Data Structures and Algorithms', 'Trees, graphs, sorting, and complexity', 4, 2, 2),
('BUS1010', 'Principles of Management', 'Organizational behavior and strategy', 3, 3, 4),
('FIN2005', 'Corporate Finance', 'Capital budgeting and valuation', 3, 4, 5);

INSERT INTO enrollments (student_id, course_id, semester_id, grade, status) VALUES
(1, 1, 5, 3.80, 'completed'),
(1, 2, 4, 3.50, 'completed'),
(1, 3, 5, 3.70, 'completed'),
(1, 4, 1, 3.40, 'completed'),
(2, 1, 5, 4.00, 'completed'),
(2, 3, 5, 3.90, 'completed'),
(2, 5, 4, 3.70, 'completed'),
(3, 4, 1, 3.10, 'completed'),
(3, 5, 2, 2.80, 'completed'),
(4, 6, 4, 3.30, 'completed'),
(5, 1, 5, NULL, 'enrolled'),
(6, 7, 5, NULL, 'enrolled');
