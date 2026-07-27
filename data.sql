-- ============================================================
-- data.sql
-- Sample data for the Student Database Management System
-- ============================================================

INSERT INTO departments (department_name) VALUES
    ('Computer Science'),
    ('Mathematics'),
    ('Physics'),
    ('Business Administration');

INSERT INTO students (first_name, last_name, email, date_of_birth, department_id) VALUES
    ('Aditi',  'Rao',      'aditi.rao@example.com',   '2003-05-14', 1),
    ('Rahul',  'Verma',    'rahul.verma@example.com', '2002-11-02', 1),
    ('Sneha',  'Iyer',     'sneha.iyer@example.com',  '2003-01-27', 2),
    ('Karan',  'Mehta',    'karan.mehta@example.com', '2001-08-19', 3),
    ('Priya',  'Nair',     'priya.nair@example.com',  '2003-03-30', 4),
    ('Arjun',  'Singh',    'arjun.singh@example.com', '2002-07-09', 1),
    ('Divya',  'Kapoor',   'divya.kapoor@example.com','2003-12-05', 2);

INSERT INTO courses (course_code, course_name, credits, department_id) VALUES
    ('CS101', 'Introduction to Programming', 4, 1),
    ('CS201', 'Data Structures',             4, 1),
    ('CS301', 'Database Systems',            3, 1),
    ('MA101', 'Calculus I',                  3, 2),
    ('MA202', 'Linear Algebra',              3, 2),
    ('PH101', 'Classical Mechanics',         4, 3),
    ('BA101', 'Principles of Management',    2, 4);

INSERT INTO enrollments (student_id, course_id, semester, grade) VALUES
    (1, 1, 'Fall 2025', 'A'),
    (1, 2, 'Fall 2025', 'A-'),
    (1, 3, 'Spring 2026', NULL),
    (2, 1, 'Fall 2025', 'B+'),
    (2, 3, 'Spring 2026', NULL),
    (3, 4, 'Fall 2025', 'A'),
    (3, 5, 'Spring 2026', NULL),
    (4, 6, 'Fall 2025', 'B'),
    (5, 7, 'Fall 2025', 'A'),
    (6, 1, 'Fall 2025', 'C+'),
    (6, 2, 'Spring 2026', NULL),
    (7, 4, 'Fall 2025', 'A-'),
    (7, 5, 'Spring 2026', NULL);
