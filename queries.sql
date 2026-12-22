-- =====================================================================
-- queries.sql — Student Course Registration
-- DBMS: PostgreSQL
-- Run order: schema.sql -> data.sql -> queries.sql
-- =====================================================================
SET client_encoding = 'UTF8';

-- Q1: Bütün tələbələri ada görə sırala (A → Z).
SELECT student_id, full_name, email
FROM students
ORDER BY full_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstər.
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Adı "A" hərfi ilə başlayan tələbələri tap.
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%'
ORDER BY full_name;

-- Q4: Bütün qeydiyyatları tələbənin adı, kursun adı, semestr və qiymətlə göstər.
SELECT s.full_name AS student_name,
       c.title     AS course_title,
       e.semester,
       e.grade
FROM enrollments AS e
JOIN students    AS s ON s.student_id  = e.student_id
JOIN courses     AS c ON c.course_code = e.course_code
ORDER BY s.full_name, e.semester, c.title;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstər.
SELECT c.course_code,
       c.title     AS course_title,
       i.full_name AS instructor_name,
       d.dept_name
FROM courses     AS c
JOIN instructors AS i ON i.instructor_id = c.instructor_id
JOIN departments AS d ON d.dept_id       = c.dept_id
ORDER BY c.course_code;

-- Q6: Hər kursdakı tələbələrin sayını göstər, 0 tələbəsi olan kurslar da daxil olmaqla.
-- DISTINCT: kursu iki semestrdə götürən tələbə bir dəfə sayılır.
SELECT c.course_code,
       c.title                      AS course_title,
       COUNT(DISTINCT e.student_id) AS student_count
FROM courses          AS c
LEFT JOIN enrollments AS e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
ORDER BY student_count DESC, c.course_code;
