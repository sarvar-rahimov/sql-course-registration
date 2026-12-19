-- Invented sample data for PostgreSQL. Run schema.sql first, then this file.
-- Preserve the original spreadsheet's students, courses and six enrollments.
SET client_encoding = 'UTF8';
BEGIN;

-- 1. Departments: the original three departments plus foreign languages.
INSERT INTO departments (dept_id, dept_name, building) VALUES
    (1, 'Kompüter elmləri', 'A korpusu'),
    (2, 'Riyaziyyat', 'C korpusu'),
    (3, 'İqtisadiyyat', 'B korpusu'),
    (4, 'Xarici dillər', 'D korpusu');

-- 2. Instructors: retain the four names as written in the spreadsheet.
INSERT INTO instructors (instructor_id, full_name, dept_id) VALUES
    (1, 'R. Həsənov', 1),
    (2, 'N. İsmayılov', 1),
    (3, 'L. Əliyeva', 2),
    (4, 'F. Quliyev', 3),
    (5, 'Sevinc Rzayeva', 2),
    (6, 'Nigar Abbasova', 4);

-- 3. Students: S101-S103 are original; S115 has no enrollments yet.
INSERT INTO students (student_id, full_name, email) VALUES
    ('S101', 'Aysel Məmmədova', 'aysel@uni.edu'),
    ('S102', 'Tural Kərimov', 'tural@uni.edu'),
    ('S103', 'Leyla Hüseynova', 'leyla@uni.edu'),
    ('S104', 'Anar Əliyev', 'anar@uni.edu'),
    ('S105', 'Aygün Həsənova', 'aygun@uni.edu'),
    ('S106', 'Arzu Quliyeva', 'arzu@uni.edu'),
    ('S107', 'Elvin Rzayev', 'elvin@uni.edu'),
    ('S108', 'Nərmin İsmayılova', 'nermin@uni.edu'),
    ('S109', 'Murad Abbasov', 'murad@uni.edu'),
    ('S110', 'Fidan Səfərova', 'fidan@uni.edu'),
    ('S111', 'Orxan Cəfərov', 'orxan@uni.edu'),
    ('S112', 'Zəhra İbrahimova', 'zehra@uni.edu'),
    ('S113', 'Kamran Vəliyev', 'kamran@uni.edu'),
    ('S114', 'Günel Ağayeva', 'gunel@uni.edu'),
    ('S115', 'Rəşad Əhmədov', 'reshad@uni.edu');

-- 4. Phones: five students have two numbers; ten have one.
INSERT INTO student_phones (student_id, phone) VALUES
    ('S101', '050-111-2233'),
    ('S101', '055-444-5566'),
    ('S102', '070-222-3344'),
    ('S103', '051-333-4455'),
    ('S103', '077-666-7788'),
    ('S104', '050-234-5678'),
    ('S104', '055-234-5678'),
    ('S105', '070-345-6789'),
    ('S106', '051-456-7890'),
    ('S107', '050-567-8901'),
    ('S107', '077-567-8901'),
    ('S108', '055-678-9012'),
    ('S109', '070-789-0123'),
    ('S110', '051-890-1234'),
    ('S111', '050-901-2345'),
    ('S112', '055-123-4567'),
    ('S112', '077-123-4567'),
    ('S113', '070-234-5680'),
    ('S114', '051-345-6791'),
    ('S115', '050-456-7802');

-- 5. Courses: CS301 deliberately has no enrollments (LEFT JOIN example).
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
    ('CS101', 'Proqramlaşdırmaya giriş', 4, 1, 1),
    ('CS205', 'Verilənlər bazası', 3, 1, 2),
    ('MATH201', 'Xətti cəbr', 3, 2, 3),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 3, 4),
    ('CS201', 'Verilənlər strukturları və alqoritmlər', 5, 1, 1),
    ('CS301', 'Əməliyyat sistemləri', 4, 1, 2),
    ('MATH101', 'Riyazi analiz', 5, 2, 3),
    ('STAT201', 'Ehtimal nəzəriyyəsi və statistika', 4, 2, 5),
    ('ECON201', 'Makroiqtisadiyyat', 4, 3, 4),
    ('ENG101', 'Akademik ingilis dili', 3, 4, 6);

-- 6. Enrollments: 36 in autumn and 14 in spring; grades span 45-98.
-- S101-S104 each take four autumn courses. S102 retakes CS101 after spring.
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
    ('S101', 'CS101', 'Payız 2026', 91),
    ('S101', 'MATH201', 'Payız 2026', 78),
    ('S101', 'CS201', 'Payız 2026', 93),
    ('S101', 'ENG101', 'Payız 2026', 89),
    ('S102', 'CS101', 'Payız 2026', 65),
    ('S102', 'CS205', 'Payız 2026', 88),
    ('S102', 'CS201', 'Payız 2026', 72),
    ('S102', 'STAT201', 'Payız 2026', 69),
    ('S103', 'MATH201', 'Payız 2026', 95),
    ('S103', 'CS205', 'Payız 2026', 96),
    ('S103', 'STAT201', 'Payız 2026', 98),
    ('S103', 'ENG101', 'Payız 2026', 94),
    ('S104', 'CS101', 'Payız 2026', 84),
    ('S104', 'MATH201', 'Payız 2026', 86),
    ('S104', 'ECON110', 'Payız 2026', 79),
    ('S104', 'ENG101', 'Payız 2026', 90),
    ('S105', 'CS101', 'Payız 2026', 70),
    ('S105', 'MATH101', 'Payız 2026', 73),
    ('S106', 'ECON110', 'Payız 2026', 80),
    ('S106', 'ECON201', 'Payız 2026', 77),
    ('S107', 'CS205', 'Payız 2026', 61),
    ('S107', 'CS201', 'Payız 2026', 57),
    ('S108', 'MATH101', 'Payız 2026', 97),
    ('S108', 'STAT201', 'Payız 2026', 92),
    ('S109', 'ECON110', 'Payız 2026', 75),
    ('S109', 'ECON201', 'Payız 2026', 83),
    ('S110', 'STAT201', 'Payız 2026', 85),
    ('S110', 'MATH201', 'Payız 2026', 82),
    ('S111', 'CS101', 'Payız 2026', 55),
    ('S111', 'ENG101', 'Payız 2026', 64),
    ('S112', 'ENG101', 'Payız 2026', 95),
    ('S112', 'ECON110', 'Payız 2026', 88),
    ('S113', 'MATH101', 'Payız 2026', 62),
    ('S113', 'CS101', 'Payız 2026', 59),
    ('S114', 'ECON201', 'Payız 2026', 87),
    ('S114', 'ENG101', 'Payız 2026', 91),
    ('S101', 'CS205', 'Yaz 2026', 90),
    ('S102', 'CS101', 'Yaz 2026', 45),
    ('S103', 'ECON110', 'Yaz 2026', 82),
    ('S104', 'MATH101', 'Yaz 2026', 87),
    ('S105', 'ENG101', 'Yaz 2026', 68),
    ('S106', 'ECON110', 'Yaz 2026', 74),
    ('S107', 'CS101', 'Yaz 2026', 52),
    ('S108', 'MATH201', 'Yaz 2026', 94),
    ('S109', 'ECON201', 'Yaz 2026', 76),
    ('S110', 'STAT201', 'Yaz 2026', 81),
    ('S111', 'CS205', 'Yaz 2026', 60),
    ('S112', 'ENG101', 'Yaz 2026', 92),
    ('S113', 'MATH101', 'Yaz 2026', 58),
    ('S114', 'ECON110', 'Yaz 2026', 85);

COMMIT;
