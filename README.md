# Student Database Management System (SQL)

A simple relational database project modeling students, departments, courses,
and enrollments — built to practice core SQL: schema design, joins,
aggregation, subqueries, views, and window functions.

Written for **SQLite** (zero setup, single file), but the SQL is close to
standard enough to port to MySQL or PostgreSQL with minor tweaks (noted below).

## Schema

```
departments (department_id, department_name)
students    (student_id, first_name, last_name, email, date_of_birth, department_id → departments)
courses     (course_id, course_code, course_name, credits, department_id → departments)
enrollments (enrollment_id, student_id → students, course_id → courses, semester, grade)
```

- One department has many students and many courses
- One student can enroll in many courses, across multiple semesters
- `grade` is `NULL` while a course is still in progress

## Files

| File          | Purpose                                                        |
|---------------|------------------------------------------------------------------|
| `schema.sql`  | Table definitions, foreign keys, and indexes                    |
| `data.sql`    | Sample rows: 4 departments, 7 students, 7 courses, 13 enrollments|
| `queries.sql` | 12 practice queries — joins, `GROUP BY`/`HAVING`, subqueries, a view, and a window function |

## Running it

**SQLite (recommended, no install beyond the CLI):**

```bash
sqlite3 student.db < schema.sql
sqlite3 student.db < data.sql
sqlite3 student.db
sqlite3> .read queries.sql
```

Or interactively:

```bash
sqlite3 student.db
sqlite> .read schema.sql
sqlite> .read data.sql
sqlite> SELECT * FROM students;
```

**MySQL / PostgreSQL:** the schema is nearly compatible. Two things to change:
- Replace `INTEGER PRIMARY KEY AUTOINCREMENT` with `INT AUTO_INCREMENT PRIMARY KEY` (MySQL) or `SERIAL PRIMARY KEY` (PostgreSQL)
- `||` string concatenation (used in a couple of queries) is PostgreSQL/SQLite syntax; MySQL needs `CONCAT(a, ' ', b)` instead

## What `queries.sql` covers

1–3. Basic `INNER JOIN`s across all four tables
4. `GROUP BY` + `COUNT` with a `LEFT JOIN` (courses with zero enrollments still show up)
5–6. Filtering on `NULL` vs non-`NULL` grades
7. `GROUP BY` + `HAVING` for departments with multiple students
8. Aggregating total credits per student
9. `WHERE ... IN (subquery)` — students with an A grade
10. Nested subquery to find the single most-enrolled course
11. A `VIEW` (`student_transcript`) that simplifies repeated joins
12. A window function (`RANK() OVER`) to rank students by courses completed

## Possible extensions

- Add a `professors` table and link it to `courses`
- Add `CHECK` constraints for valid grade values
- Wrap common queries in stored procedures (MySQL/PostgreSQL)
- Build a small app on top (e.g. Java/Python) that queries this schema

## License

MIT — free to use as a starting point for your own projects.
