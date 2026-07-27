-- ============================================================
-- queries.sql
-- Sample queries demonstrating core SQL concepts:
-- joins, aggregation, grouping, subqueries, and views.
-- ============================================================

-- 1. List every student with their department name (INNER JOIN)
SELECT s.first_name, s.last_name, d.department_name
FROM students s
JOIN departments d ON s.department_id = d.department_id
ORDER BY d.department_name, s.last_name;

-- 2. List all courses along with the department offering them
SELECT c.course_code, c.course_name, c.credits, d.department_name
FROM courses c
JOIN departments d ON c.department_id = d.department_id
ORDER BY d.department_name, c.course_code;

-- 3. Full enrollment report: student, course, semester, grade
SELECT s.first_name || ' ' || s.last_name AS student_name,
       c.course_name,
       e.semester,
       e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c  ON e.course_id  = c.course_id
ORDER BY student_name, e.semester;

-- 4. Number of students enrolled in each course (GROUP BY + COUNT)
SELECT c.course_name, COUNT(e.student_id) AS total_enrolled
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER BY total_enrolled DESC;

-- 5. Students who have completed at least one course with a grade (i.e. not currently in progress)
SELECT DISTINCT s.first_name, s.last_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.grade IS NOT NULL;

-- 6. Students currently taking a course with no grade yet (in-progress courses)
SELECT s.first_name, s.last_name, c.course_name, e.semester
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c  ON e.course_id  = c.course_id
WHERE e.grade IS NULL;

-- 7. Departments that have more than 1 student enrolled (GROUP BY + HAVING)
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments d
JOIN students s ON d.department_id = s.department_id
GROUP BY d.department_name
HAVING COUNT(s.student_id) > 1;

-- 8. Total credits each student is taking across all enrollments (subquery + join)
SELECT s.first_name, s.last_name, SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
GROUP BY s.student_id
ORDER BY total_credits DESC;

-- 9. Students who scored an 'A' or 'A-' in any course (using a subquery)
SELECT first_name, last_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    WHERE grade IN ('A', 'A-')
);

-- 10. Course with the highest enrollment (subquery with MAX)
SELECT c.course_name, COUNT(e.student_id) AS enrolled
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id
HAVING COUNT(e.student_id) = (
    SELECT MAX(enrolled_count)
    FROM (
        SELECT COUNT(student_id) AS enrolled_count
        FROM enrollments
        GROUP BY course_id
    )
);

-- 11. A reusable VIEW: student transcript (student + course + grade)
DROP VIEW IF EXISTS student_transcript;
CREATE VIEW student_transcript AS
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       c.course_code,
       c.course_name,
       e.semester,
       e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Use the view like a table:
SELECT * FROM student_transcript WHERE student_name = 'Aditi Rao';

-- 12. Rank students by number of courses completed (window function)
SELECT student_name,
       COUNT(*) AS courses_taken,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS rank_position
FROM student_transcript
GROUP BY student_name;
