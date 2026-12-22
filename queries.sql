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

-- Q7: Ən azı 3 fərqli tələbəsi olan hər kursun orta qiymətini göstər.
SELECT c.course_code,
       c.title                      AS course_title,
       COUNT(DISTINCT e.student_id) AS student_count,
       ROUND(AVG(e.grade), 2)        AS average_grade
FROM enrollments AS e
JOIN courses     AS c ON c.course_code = e.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY c.course_code;

-- Q8: "Payız 2026" semestrində 3-dən çox kurs götürən tələbələri və kurs sayını göstər.
SELECT s.student_id,
       s.full_name,
       COUNT(*) AS course_count
FROM enrollments AS e
JOIN students    AS s ON s.student_id = e.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.student_id;

-- Q9: Orta qiyməti bütün qiymətlərin ümumi ortasından yüksək olan tələbələri göstər.
SELECT s.student_id,
       s.full_name,
       ROUND(AVG(e.grade), 2) AS average_grade
FROM enrollments AS e
JOIN students    AS s ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY average_grade DESC, s.student_id;

-- Q10: Hər tələbənin "Payız 2026" üzrə ümumi kreditini azalan sıra ilə göstər.
-- Bu semestrdə qeydiyyatı olmayan tələbənin ümumi krediti 0-dır.
SELECT s.student_id,
       s.full_name,
       COALESCE(SUM(c.credits), 0) AS total_credits
FROM students         AS s
LEFT JOIN enrollments AS e ON e.student_id = s.student_id
                          AND e.semester = 'Payız 2026'
LEFT JOIN courses     AS c ON c.course_code = e.course_code
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC, s.student_id;

-- Q11: S111 tələbəsinin CS101 kursunda "Payız 2026" qiymətini 55-dən 65-ə düzəlt.
UPDATE enrollments
SET grade = 65
WHERE student_id = 'S111'
  AND course_code = 'CS101'
  AND semester = 'Payız 2026'
  AND grade = 55
RETURNING *;

-- Q12: S113 tələbəsinin yalnız MATH101 kursu üzrə "Yaz 2026" qeydiyyatını sil.
DELETE FROM enrollments
WHERE student_id = 'S113'
  AND course_code = 'MATH101'
  AND semester = 'Yaz 2026'
RETURNING *;
