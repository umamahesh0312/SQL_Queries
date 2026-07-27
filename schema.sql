-- ============================================================
-- schema.sql
-- Student Database Management System
-- Compatible with SQLite (also portable to MySQL/PostgreSQL
-- with minor type tweaks noted in comments).
-- ============================================================

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS departments;

-- Departments offering courses
CREATE TABLE departments (
    department_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    department_name TEXT NOT NULL UNIQUE
);

-- Students enrolled in the institution
CREATE TABLE students (
    student_id      INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name      TEXT NOT NULL,
    last_name       TEXT NOT NULL,
    email           TEXT NOT NULL UNIQUE,
    date_of_birth   DATE,
    department_id   INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Courses offered by departments
CREATE TABLE courses (
    course_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    course_code     TEXT NOT NULL UNIQUE,
    course_name     TEXT NOT NULL,
    credits         INTEGER NOT NULL CHECK (credits > 0),
    department_id   INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Enrollments: which student took which course, and their grade
CREATE TABLE enrollments (
    enrollment_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id      INTEGER NOT NULL,
    course_id       INTEGER NOT NULL,
    semester        TEXT NOT NULL,        -- e.g. 'Fall 2025'
    grade           TEXT,                 -- e.g. 'A', 'B+', NULL if in progress
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    UNIQUE (student_id, course_id, semester)
);

-- Helpful indexes for common lookups
CREATE INDEX idx_students_department ON students(department_id);
CREATE INDEX idx_courses_department ON courses(department_id);
CREATE INDEX idx_enrollments_student ON enrollments(student_id);
CREATE INDEX idx_enrollments_course ON enrollments(course_id);
