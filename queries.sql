-- =====================================================================
-- queries.sql : sorğular (schema.sql və data.sql-dən SONRA işlədilir)
-- Qeyd: Q11 və Q12 məlumatı dəyişir. Bazanı ilkin vəziyyətə qaytarmaq
-- üçün schema.sql və data.sql-i yenidən işlədin.
-- =====================================================================

-- Q1: Bütün tələbələri ada görə sıralayın (A -> Z).
SELECT student_id, student_name, email
FROM students
ORDER BY student_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4;

-- Q3: Adı 'A' hərfi ilə başlayan tələbələri tapın (LIKE istifadə edin).
SELECT student_id, student_name, email
FROM students
WHERE student_name LIKE 'A%';

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin (JOIN).
SELECT s.student_name, c.course_title, e.semester, e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_code = c.course_code
ORDER BY e.semester, s.student_name;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
-- Kursun fakültəsi müəllim vasitəsilə tapılır: courses -> instructors -> departments
SELECT c.course_code, c.course_title, i.instructor_name, d.dept_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id
JOIN departments d ON i.dept_id = d.dept_id
ORDER BY d.dept_name, c.course_code;

-- Q6: Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla (LEFT JOIN + GROUP BY).
SELECT c.course_code, c.course_title, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.course_title
ORDER BY student_count DESC;

-- Q7: Hər kursun orta qiymətini göstərin, yalnız ən azı 3 tələbəsi olan kurslar üçün (HAVING).
SELECT c.course_code, c.course_title, ROUND(AVG(e.grade), 2) AS avg_grade, COUNT(e.student_id) AS student_count
FROM courses c
JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(e.student_id) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT s.student_id, s.student_name, COUNT(e.course_code) AS course_count
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.student_name
HAVING COUNT(e.course_code) > 3
ORDER BY course_count DESC;

-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tapın (alt sorğu).
SELECT s.student_id, s.student_name, ROUND(AVG(e.grade), 2) AS student_avg
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY student_avg DESC;

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
SELECT s.student_id, s.student_name, SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_code = c.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.student_name
ORDER BY total_credits DESC;

-- Q11: UPDATE: qiymət səhv daxil edilib - bir tələbənin bir kursdakı qiymətini dəyişin.
-- (Tural Kərimovun Payız 2026-da CS101 kursundakı 65 balını 75 olaraq yeniləyirik)
UPDATE enrollments
SET grade = 75
WHERE student_id = 'S102'
  AND course_code = 'CS101'
  AND semester = 'Payız 2026';

-- Q12: DELETE: tələbə kursdan çıxır - həmin bir qeydiyyatı silin.
-- (Zəhra Əhmədovanın Yaz 2026-da ECON210 kursuna qeydiyyatını silirik)
DELETE FROM enrollments
WHERE student_id = 'S113'
  AND course_code = 'ECON210'
  AND semester = 'Yaz 2026';
