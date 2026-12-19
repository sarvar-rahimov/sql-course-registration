-- =====================================================================
-- schema.sql — Student Course Registration (final 3NF design)
-- DBMS: PostgreSQL
-- Run order: schema.sql -> data.sql -> queries.sql
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. Drop old tables so this file can be run again.
--    Child tables (the ones that have foreign keys) are dropped first,
--    then the parent tables they point to.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

-- ---------------------------------------------------------------------
-- 2. Create tables. Parent tables are created before the child tables
--    that reference them.
-- ---------------------------------------------------------------------

-- Departments (fakültələr): the building depends only on the department.
CREATE TABLE departments (
    dept_id     INT          NOT NULL,
    dept_name   VARCHAR(100) NOT NULL,
    building    VARCHAR(50)  NOT NULL,
    CONSTRAINT pk_departments      PRIMARY KEY (dept_id),
    CONSTRAINT uq_departments_name UNIQUE (dept_name)
);

-- Instructors (müəllimlər): each instructor belongs to one department.
CREATE TABLE instructors (
    instructor_id INT          NOT NULL,
    full_name     VARCHAR(100) NOT NULL,
    dept_id       INT          NOT NULL,
    CONSTRAINT pk_instructors      PRIMARY KEY (instructor_id),
    CONSTRAINT fk_instructors_dept FOREIGN KEY (dept_id)
        REFERENCES departments (dept_id)
);

-- Students (tələbələr): each email is used by only one student.
CREATE TABLE students (
    student_id  VARCHAR(10)  NOT NULL,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL,
    CONSTRAINT pk_students       PRIMARY KEY (student_id),
    CONSTRAINT uq_students_email UNIQUE (email)
);

-- Student phones (tələbə telefonları): one row per phone number (1NF).
CREATE TABLE student_phones (
    student_id  VARCHAR(10) NOT NULL,
    phone       VARCHAR(20) NOT NULL,
    CONSTRAINT pk_student_phones         PRIMARY KEY (student_id, phone),
    CONSTRAINT fk_student_phones_student FOREIGN KEY (student_id)
        REFERENCES students (student_id) ON DELETE CASCADE
);

-- Courses (kurslar): each course belongs to one department
-- and is taught by one instructor.
CREATE TABLE courses (
    course_code   VARCHAR(10)  NOT NULL,
    title         VARCHAR(100) NOT NULL,
    credits       INT          NOT NULL,
    dept_id       INT          NOT NULL,
    instructor_id INT          NOT NULL,
    CONSTRAINT pk_courses            PRIMARY KEY (course_code),
    CONSTRAINT ck_courses_credits    CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_dept       FOREIGN KEY (dept_id)
        REFERENCES departments (dept_id),
    CONSTRAINT fk_courses_instructor FOREIGN KEY (instructor_id)
        REFERENCES instructors (instructor_id)
);

-- Enrollments (qeydiyyatlar): junction table for the M:N relationship
-- between students and courses. The composite primary key stops the same
-- student from enrolling in the same course twice in the same semester,
-- but still allows retaking the course in another semester.
CREATE TABLE enrollments (
    student_id   VARCHAR(10) NOT NULL,
    course_code  VARCHAR(10) NOT NULL,
    semester     VARCHAR(20) NOT NULL,
    grade        INT,
    CONSTRAINT pk_enrollments         PRIMARY KEY (student_id, course_code, semester),
    CONSTRAINT ck_enrollments_grade   CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT fk_enrollments_student FOREIGN KEY (student_id)
        REFERENCES students (student_id) ON DELETE CASCADE,
    CONSTRAINT fk_enrollments_course  FOREIGN KEY (course_code)
        REFERENCES courses (course_code)
);
