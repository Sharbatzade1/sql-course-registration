# Tələbələrin Kurslara Qeydiyyatı — Fərdi SQL Layihəsi

**Tələbə:** Əmrah Şərbətzadə  
**Tələbə ID:** M2026200732  
**İstifadə olunan DBMS:** PostgreSQL (pgAdmin 4)

## Layihə haqqında
Bu layihə universitetin Qeydiyyat ofisinin istifadə etdiyi normallaşdırılmamış (çoxqiymətli və təkrarlanan məlumatlarla dolu) cədvəli 3NF-ə (Üçüncü Normal Forma) uyğun relyasiyalı verilənlər bazasına çevirir.

## Repozitoriya strukturu
```text
sql-course-registration/
├── README.md            # Layihə haqqında məlumat və işlətmə qaydaları
├── normalization.pdf    # Hissə 1: Anomaliyalar, 1NF, 2NF, 3NF addımları və izahlar
├── er_diagram.png       # Hissə 2: Son 3NF dizaynının ER diaqramı
├── schema.sql           # Hissə 3: Cədvəllərin və məhdudiyyətlərin yaradılması
├── data.sql             # Hissə 4: Nümunə məlumatların daxil edilməsi
└── queries.sql          # Hissə 5: Q1–Q12 SQL sorğuları
```

## Verilənlər bazası dizaynı
Son dizayn 3NF-ə uyğun 6 cədvəldən ibarətdir:

| Cədvəl | Təsvir |
|---|---|
| `departments` | Fakültələr (ad və korpus) |
| `instructors` | Müəllimlər, hər biri bir fakültəyə bağlıdır |
| `courses` | Kurslar, hər biri bir müəllimə bağlıdır (fakültə müəllim vasitəsilə tapılır) |
| `students` | Tələbələr (ad və unikal e-poçt) |
| `student_phones` | Tələbələrin telefon nömrələri (bir tələbənin bir neçə nömrəsi ola bilər) |
| `enrollments` | Qeydiyyatlar (tələbə, kurs, semestr, qiymət); tələbə ilə kurs arasında çox-çox əlaqəni təmin edir |

`enrollments` cədvəlinin birincili açarı `(student_id, course_code, semester)` mürəkkəb açarıdır. Bu, eyni tələbənin eyni semestrdə eyni kursa iki dəfə yazılmasının qarşısını alır.

## Necə işlətmək olar
1. PostgreSQL-də boş baza yaradın (məsələn, `course_registration`, UTF8 kodlaşdırması ilə).
2. pgAdmin-də bazaya sağ klik edin və **Query Tool** açın.
3. Faylları **bu ardıcıllıqla** açıb işlədin (F5):
   1. `schema.sql` — cədvəlləri silib yenidən yaradır (təkrar işlətmək olar)
   2. `data.sql` — nümunə məlumatları daxil edir
   3. `queries.sql` — Q1–Q12 sorğuları (sorğuları ayrı-ayrı seçib işlədin)

**Qeyd:** Q11 (UPDATE) və Q12 (DELETE) məlumatı dəyişir. İlkin vəziyyətə qayıtmaq üçün `schema.sql` və `data.sql`-i yenidən işlədin.

## Nümunə məlumatlar
`data.sql` faylında 4 fakültə, 6 müəllim, 15 tələbə, 10 kurs və 42 qeydiyyat (2 semestr: Payız 2026 və Yaz 2026) var. Məlumatlar sorğuları dəstəkləyir: heç bir tələbəsi olmayan kurs (`PHYS101`), heç bir kursa yazılmamış tələbə (`S115`) və Payız 2026-da 3-dən çox kurs götürən tələbələr var.
