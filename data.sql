-- =====================================================================
-- data.sql : nümunə məlumatlar (schema.sql-dən SONRA işlədilir)
-- =====================================================================

-- 1. Fakültələr (4 ədəd)
INSERT INTO departments (dept_id, dept_name, building) VALUES
(1, 'Kompüter elmləri', 'A korpusu'),
(2, 'Riyaziyyat', 'C korpusu'),
(3, 'İqtisadiyyat', 'B korpusu'),
(4, 'Fizika', 'D korpusu');

-- 2. Müəllimlər (6 ədəd)
INSERT INTO instructors (instructor_id, instructor_name, dept_id) VALUES
(1, 'R. Həsənov', 1),
(2, 'N. İsmayılov', 1),
(3, 'L. Əliyeva', 2),
(4, 'F. Quliyev', 3),
(5, 'E. Məmmədov', 4),
(6, 'K. Babayeva', 2);

-- 3. Tələbələr (15 ədəd - S115 heç bir kursa yazılmayıb)
INSERT INTO students (student_id, student_name, email) VALUES
('S101', 'Aysel Məmmədova', 'aysel@uni.edu'),
('S102', 'Tural Kərimov', 'tural@uni.edu'),
('S103', 'Leyla Hüseynova', 'leyla@uni.edu'),
('S104', 'Kamran Əliyev', 'kamran@uni.edu'),
('S105', 'Nigar Rəhimova', 'nigar@uni.edu'),
('S106', 'Elvin Qasımov', 'elvin@uni.edu'),
('S107', 'Səbinə Cəfərova', 'sabina@uni.edu'),
('S108', 'Rəşad Vəliyev', 'rashad@uni.edu'),
('S109', 'Günel Nəsirova', 'gunel@uni.edu'),
('S110', 'Fərid Səfərov', 'farid@uni.edu'),
('S111', 'Aytən Mustafayeva', 'ayten@uni.edu'),
('S112', 'Orxan Şükürov', 'orxan@uni.edu'),
('S113', 'Zəhra Əhmədova', 'zahra@uni.edu'),
('S114', 'Vüsal Məhərrəmov', 'vusal@uni.edu'),
('S115', 'Nəzrin Həsənli', 'nazrin@uni.edu');

-- 4. Tələbə telefonları
INSERT INTO student_phones (student_id, phone_number) VALUES
('S101', '050-111-2233'),
('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'),
('S103', '077-666-7788'),
('S104', '050-555-1122'),
('S105', '055-666-2233'),
('S106', '070-777-3344'),
('S107', '051-888-4455'),
('S108', '050-999-5566'),
('S109', '055-123-4567'),
('S110', '070-234-5678'),
('S111', '051-345-6789'),
('S112', '077-456-7890'),
('S113', '050-567-8901'),
('S114', '055-678-9012'),
('S115', '070-789-0123');

-- 5. Kurslar (10 ədəd - PHYS101 kursunun 0 tələbəsi var)
-- Kursun fakültəsi müəllim vasitəsilə tapılır (dept_id courses-da yoxdur)
INSERT INTO courses (course_code, course_title, credits, instructor_id) VALUES
('CS101', 'Proqramlaşdırmaya giriş', 4, 1),
('CS205', 'Verilənlər bazası', 3, 2),
('CS301', 'Alqoritmlər', 4, 1),
('CS310', 'Süni intellekt', 4, 2),
('MATH201', 'Xətti cəbr', 3, 3),
('MATH202', 'Ehtimal nəzəriyyəsi', 3, 6),
('ECON110', 'Mikroiqtisadiyyat', 3, 4),
('ECON210', 'Makroiqtisadiyyat', 3, 4),
('PHYS101', 'Ümumi fizika', 4, 5),
('PHYS205', 'Kvant mexanikası', 3, 5);

-- 6. Qeydiyyatlar (42 ədəd - 2 semestr: Payız 2026 və Yaz 2026)
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
-- S101 (Payız 2026-da 4 kurs)
('S101', 'CS101', 'Payız 2026', 91),
('S101', 'MATH201', 'Payız 2026', 78),
('S101', 'CS205', 'Payız 2026', 85),
('S101', 'ECON110', 'Payız 2026', 90),
-- S102 (Payız 2026-da 4 kurs)
('S102', 'CS101', 'Payız 2026', 65),
('S102', 'CS205', 'Payız 2026', 88),
('S102', 'MATH201', 'Payız 2026', 72),
('S102', 'CS301', 'Payız 2026', 80),
-- S103
('S103', 'MATH201', 'Payız 2026', 95),
('S103', 'ECON110', 'Yaz 2026', 82),
('S103', 'CS101', 'Payız 2026', 89),
-- S104 (Payız 2026-da 4 kurs)
('S104', 'CS101', 'Payız 2026', 74),
('S104', 'CS205', 'Payız 2026', 79),
('S104', 'CS301', 'Payız 2026', 83),
('S104', 'CS310', 'Payız 2026', 92),
-- S105
('S105', 'MATH201', 'Payız 2026', 84),
('S105', 'MATH202', 'Payız 2026', 86),
('S105', 'ECON110', 'Yaz 2026', 77),
-- S106
('S106', 'CS101', 'Payız 2026', 68),
('S106', 'CS205', 'Yaz 2026', 71),
('S106', 'ECON210', 'Payız 2026', 75),
-- S107
('S107', 'CS301', 'Payız 2026', 93),
('S107', 'CS310', 'Payız 2026', 96),
('S107', 'MATH202', 'Yaz 2026', 90),
-- S108
('S108', 'ECON110', 'Payız 2026', 62),
('S108', 'ECON210', 'Payız 2026', 67),
('S108', 'MATH201', 'Yaz 2026', 70),
-- S109
('S109', 'CS101', 'Payız 2026', 87),
('S109', 'PHYS205', 'Payız 2026', 81),
('S109', 'CS205', 'Payız 2026', 85),
-- S110
('S110', 'MATH202', 'Payız 2026', 76),
('S110', 'PHYS205', 'Yaz 2026', 79),
('S110', 'ECON210', 'Payız 2026', 83),
-- S111
('S111', 'CS301', 'Payız 2026', 94),
('S111', 'CS310', 'Yaz 2026', 91),
('S111', 'MATH201', 'Payız 2026', 88),
-- S112
('S112', 'CS101', 'Yaz 2026', 73),
('S112', 'CS205', 'Payız 2026', 80),
-- S113
('S113', 'ECON110', 'Payız 2026', 85),
('S113', 'ECON210', 'Yaz 2026', 88),
-- S114
('S114', 'PHYS205', 'Payız 2026', 74),
('S114', 'MATH202', 'Payız 2026', 82);

-- ID-ləri əl ilə yazdığımız üçün SERIAL sayğaclarını yeniləyirik,
-- əks halda sonradan ID verilmədən edilən INSERT toqquşa bilər.
SELECT setval(pg_get_serial_sequence('departments', 'dept_id'),
              (SELECT MAX(dept_id) FROM departments));
SELECT setval(pg_get_serial_sequence('instructors', 'instructor_id'),
              (SELECT MAX(instructor_id) FROM instructors));
