-- =====================================================================
-- schema.sql : Tələbələrin kurslara qeydiyyatı (PostgreSQL)
-- Cədvəllər: departments, instructors, courses, students,
--            student_phones, enrollments  (3NF)
-- =====================================================================

-- Köhnə cədvəllərin silinməsi (əvvəlcə asılı olan "uşaq" cədvəllər)
DROP TABLE IF EXISTS enrollments    CASCADE;
DROP TABLE IF EXISTS student_phones CASCADE;
DROP TABLE IF EXISTS courses        CASCADE;
DROP TABLE IF EXISTS instructors    CASCADE;
DROP TABLE IF EXISTS students       CASCADE;
DROP TABLE IF EXISTS departments    CASCADE;

-- 1. Fakültələr
CREATE TABLE departments (
    dept_id   SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    building  VARCHAR(50)  NOT NULL
);

-- 2. Müəllimlər (hər müəllim bir fakültəyə aiddir)
CREATE TABLE instructors (
    instructor_id   SERIAL PRIMARY KEY,
    instructor_name VARCHAR(100) NOT NULL,
    dept_id         INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- 3. Kurslar (kursun fakültəsi müəllim vasitəsilə tapılır)
CREATE TABLE courses (
    course_code   VARCHAR(10)  PRIMARY KEY,
    course_title  VARCHAR(100) NOT NULL,
    credits       INT NOT NULL CHECK (credits BETWEEN 1 AND 6),
    instructor_id INT NOT NULL,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

-- 4. Tələbələr
CREATE TABLE students (
    student_id   VARCHAR(10)  PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE
);

-- 5. Tələbə telefonları (bir tələbənin bir neçə nömrəsi ola bilər)
CREATE TABLE student_phones (
    student_id   VARCHAR(10) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, phone_number),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- 6. Qeydiyyatlar (tələbə ↔ kurs, çox-çox əlaqə)
-- Mürəkkəb açar eyni tələbənin eyni semestrdə eyni kursa
-- iki dəfə yazılmasının qarşısını alır.
CREATE TABLE enrollments (
    student_id  VARCHAR(10) NOT NULL,
    course_code VARCHAR(10) NOT NULL,
    semester    VARCHAR(20) NOT NULL,
    grade       INT CHECK (grade BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_code, semester),
    FOREIGN KEY (student_id)  REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_code) REFERENCES courses(course_code) ON DELETE CASCADE
);
