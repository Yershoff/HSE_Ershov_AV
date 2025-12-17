Markdown
Copy
Code
Preview
# 📚 Документация базы данных `university_db`

## 📖 Обзор

База данных для управления учебным процессом в университете. Поддерживает учет студентов, преподавателей, предметов, записей на курсы, выставления оценок и назначения преподавателей.

**Версия MySQL:** 8.0.43  
**Кодировка:** `utf8mb4` with `utf8mb4_0900_ai_ci` collation

---

## 📊 ER-диаграмма
┌─────────────────┐
│    students     │
│ (Студенты)      │
└────────┬────────┘
│
│ 1
│ │
│ │
▼ ▼
┌────────────────────────┐
│    enrollments         │
│ (Записи на предметы)   │
└────────┬───────────────┘
│
│ N
│ │
┌────┴────┐
│         │
▼         ▼
┌──────────┐  ┌──────────┐
│ subjects │  │ grades   │
│(Предметы)│  │(Оценки)  │
└────┬─────┘  └────┬─────┘
│             │
│ N           │ N
│ │           │ │
▼ ▼           ▼ ▼
┌─────────────────────────┐
│   teaching_assignments  │
│ (Назначения преподават.)│
└────────┬────────────────┘
│
│ N
│ │
┌┴┐
▼ ▼
┌─────────────────┐
│    teachers     │
│ (Преподаватели) │
└─────────────────┘
Copy

---

## 🗂️ Описание таблиц

### 1. `students` — Студенты

Хранит информацию о студентах университета.

| Поле | Тип | NULL | Ключ | По умолчанию | Описание |
|------|-----|------|------|--------------|----------|
| `student_id` | `INT` | NO | PRIMARY | `AUTO_INCREMENT` | Уникальный ID студента |
| `full_name` | `VARCHAR(255)` | NO | - | - | ФИО студента |
| `birth_date` | `DATE` | NO | - | - | Дата рождения |
| `email` | `VARCHAR(50)` | YES | - | `NULL` | Электронная почта |
| `phone` | `VARCHAR(20)` | NO | - | - | Телефон |
| `group_number` | `VARCHAR(20)` | YES | - | `NULL` | Номер учебной группы |

**Индексы:**
- `PRIMARY` — `student_id`
- `idx_students_full_name` — `full_name`
- `idx_students_email` — `email`

**Ограничения:**
- `students_chk_1`: `email` должен содержать `@` или быть `NULL`

---

### 2. `teachers` — Преподаватели

Информация о преподавательском составе.

| Поле | Тип | NULL | Ключ | По умолчанию | Описание |
|------|-----|------|------|--------------|----------|
| `teacher_id` | `INT` | NO | PRIMARY | `AUTO_INCREMENT` | Уникальный ID преподавателя |
| `full_name` | `VARCHAR(255)` | NO | - | - | ФИО преподавателя |
| `birth_date` | `DATE` | NO | - | - | Дата рождения |
| `email` | `VARCHAR(50)` | YES | - | `NULL` | Электронная почта |
| `phone` | `VARCHAR(20)` | NO | - | - | Телефон |
| `department` | `VARCHAR(100)` | NO | - | - | Кафедра |

**Индексы:**
- `PRIMARY` — `teacher_id`
- `idx_teachers_full_name` — `full_name`
- `idx_teachers_email` — `email`

**Ограничения:**
- `teachers_chk_1`: `email` должен содержать `@` или быть `NULL`

---

### 3. `subjects` — Предметы

Справочник учебных дисциплин.

| Поле | Тип | NULL | Ключ | По умолчанию | Описание |
|------|-----|------|------|--------------|----------|
| `subject_id` | `INT` | NO | PRIMARY | `AUTO_INCREMENT` | Уникальный ID предмета |
| `subject_name` | `VARCHAR(255)` | NO | - | - | Название предмета |
| `category` | `VARCHAR(50)` | NO | - | - | Категория (enum) |
| `description` | `TEXT` | YES | - | `NULL` | Описание курса |
| `credits` | `INT` | YES | - | `NULL` | Количество кредитов |

**Категории предметов:**
- `Математические`
- `Гуманитарные`
- `Естественные`
- `Прочие`

**Ограничения:**
- `subjects_chk_1`: `category` должна быть одним из 4-х значений

---

### 4. `enrollments` — Записи студентов на предметы

Отслеживает, какие студенты записаны на какие предметы в конкретном семестре.

| Поле | Тип | NULL | Ключ | По умолчанию | Описание |
|------|-----|------|------|--------------|----------|
| `enrollment_id` | `INT` | NO | PRIMARY | `AUTO_INCREMENT` | Уникальный ID записи |
| `student_id` | `INT` | NO | FK | - | ID студента |
| `subject_id` | `INT` | NO | FK | - | ID предмета |
| `academic_year` | `VARCHAR(9)` | NO | - | - | Учебный год (например, "2024-2025") |
| `semester` | `INT` | NO | - | - | Номер семестра (1 или 2) |
| `enrolled_date` | `DATE` | YES | - | `NULL` | Дата записи |

**Индексы:**
- `PRIMARY` — `enrollment_id`
- `uk_enrollments` — UNIQUE (`student_id`, `subject_id`, `academic_year`, `semester`)
- `idx_enrollments_student` — `student_id`
- `idx_enrollments_subject` — `subject_id`

**Ограничения:**
- `enrollments_ibfk_1`: FK → `students(student_id)` (CASCADE DELETE)
- `enrollments_ibfk_2`: FK → `subjects(subject_id)` (CASCADE DELETE)
- `enrollments_chk_1`: `semester` IN (1, 2)

---

### 5. `grades` — Оценки

Хранит выставленные оценки студентам.

| Поле | Тип | NULL | Ключ | По умолчанию | Описание |
|------|-----|------|------|--------------|----------|
| `grade_id` | `INT` | NO | PRIMARY | `AUTO_INCREMENT` | Уникальный ID оценки |
| `student_id` | `INT` | NO | FK | - | ID студента |
| `subject_id` | `INT` | NO | FK | - | ID предмета |
| `teacher_id` | `INT` | NO | FK | - | ID преподавателя |
| `grade` | `INT` | NO | - | - | Оценка (1-5) |
| `grade_date` | `DATE` | YES | - | `NULL` | Дата выставления |
| `academic_year` | `VARCHAR(9)` | NO | - | - | Учебный год |
| `semester` | `INT` | NO | - | - | Семестр (1 или 2) |

**Индексы:**
- `PRIMARY` — `grade_id`
- `idx_grades_student` — `student_id`
- `idx_grades_subject` — `subject_id`
- `idx_grades_teacher` — `teacher_id`

**Ограничения:**
- `grades_ibfk_1`: FK → `students(student_id)` (CASCADE DELETE)
- `grades_ibfk_2`: FK → `subjects(subject_id)` (CASCADE DELETE)
- `grades_ibfk_3`: FK → `teachers(teacher_id)` (CASCADE DELETE)
- `grades_chk_1`: `grade` BETWEEN 1 AND 5
- `grades_chk_2`: `semester` IN (1, 2)

---

### 6. `teaching_assignments` — Назначения преподавателей

Связывает преподавателей с предметами, которые они ведут в конкретном семестре.

| Поле | Тип | NULL | Ключ | По умолчанию | Описание |
|------|-----|------|------|--------------|----------|
| `assignment_id` | `INT` | NO | PRIMARY | `AUTO_INCREMENT` | Уникальный ID назначения |
| `teacher_id` | `INT` | NO | FK | - | ID преподавателя |
| `subject_id` | `INT` | NO | FK | - | ID предмета |
| `academic_year` | `VARCHAR(9)` | NO | - | - | Учебный год |
| `semester` | `INT` | NO | - | - | Семестр (1 или 2) |
| `assigned_date` | `DATE` | YES | - | `NULL` | Дата назначения |

**Индексы:**
- `PRIMARY` — `assignment_id`
- `uk_teaching` — UNIQUE (`teacher_id`, `subject_id`, `academic_year`, `semester`)
- `idx_teaching_assignments_teacher` — `teacher_id`
- `idx_teaching_assignments_subject` — `subject_id`

**Ограничения:**
- `teaching_assignments_ibfk_1`: FK → `teachers(teacher_id)` (CASCADE DELETE)
- `teaching_assignments_ibfk_2`: FK → `subjects(subject_id)` (CASCADE DELETE)
- `teaching_assignments_chk_1`: `semester` IN (1, 2)

---

## 🔗 Связи между таблицами

1. **students** → **enrollments**: 1:N (ON DELETE CASCADE)
2. **subjects** → **enrollments**: 1:N (ON DELETE CASCADE)
3. **students** → **grades**: 1:N (ON DELETE CASCADE)
4. **subjects** → **grades**: 1:N (ON DELETE CASCADE)
5. **teachers** → **grades**: 1:N (ON DELETE CASCADE)
6. **teachers** → **teaching_assignments**: 1:N (ON DELETE CASCADE)
7. **subjects** → **teaching_assignments**: 1:N (ON DELETE CASCADE)

---

## 💡 Примеры SQL-запросов

### 1. Получить всех студентов с их оценками
```sql
SELECT 
    s.full_name,
    sub.subject_name,
    g.grade,
    g.grade_date,
    t.full_name AS teacher_name
FROM grades g
JOIN students s ON g.student_id = s.student_id
JOIN subjects sub ON g.subject_id = sub.subject_id
JOIN teachers t ON g.teacher_id = t.teacher_id
WHERE g.academic_year = '2024-2025';
2. Найти студентов, записанных на конкретный предмет
sql
Copy
SELECT 
    s.full_name,
    s.group_number,
    e.enrolled_date
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.subject_id = 1 
  AND e.academic_year = '2024-2025' 
  AND e.semester = 1;
3. Средний балл по каждому студенту
sql
Copy
SELECT 
    s.student_id,
    s.full_name,
    AVG(g.grade) AS average_grade
FROM students s
JOIN grades g ON s.student_id = g.student_id
WHERE g.academic_year = '2024-2025'
GROUP BY s.student_id, s.full_name
ORDER BY average_grade DESC;
4. Преподаватели и их предметы в текущем семестре
sql
Copy
SELECT 
    t.full_name AS teacher,
    t.department,
    sub.subject_name,
    sub.category
FROM teaching_assignments ta
JOIN teachers t ON ta.teacher_id = t.teacher_id
JOIN subjects sub ON ta.subject_id = sub.subject_id
WHERE ta.academic_year = '2024-2025' AND ta.semester = 1;
5. Студенты без оценок за текущий семестр
sql
Copy
SELECT 
    s.full_name,
    s.group_number,
    sub.subject_name
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN subjects sub ON e.subject_id = sub.subject_id
LEFT JOIN grades g ON e.student_id = g.student_id 
  AND e.subject_id = g.subject_id 
  AND e.academic_year = g.academic_year 
  AND e.semester = g.semester
WHERE g.grade_id IS NULL
  AND e.academic_year = '2024-2025';
📌 Особенности и рекомендации
Консистентность данных
Все внешние ключи используют ON DELETE CASCADE — при удалении родительской записи удаляются все дочерние
Уникальные ключи предотвращают дублирование записей:
Нельзя записать студента дважды на один предмет в один семестр
Нельзя назначить преподавателя дважды на один предмет в один семестр
Производительность
Добавлены индексы на все внешние ключи и часто используемые поля (full_name, email)
Составные уникальные ключи обеспечивают быстрый поиск дубликатов
Валидация данных
Оценки ограничены диапазоном 1-5
Семестр только 1 или 2
Email валидируется на наличие символа @
Категории предметов строго ограничены списком
Рекомендуемые улучшения
Добавить таблицу departments для нормализации кафедр
Добавить created_at и updated_at поля для аудита
Рассмотреть возможность добавления таблицы semesters для управления учебными периодами
Добавить индекс на academic_year, semester для частых запросов по семестрам
🔄 Последовательность создания таблиц
При ручном создании базы соблюдайте порядок:
sql
Copy
1. students
2. teachers
3. subjects
4. enrollments
5. teaching_assignments
6. grades
Это важно из-за внешних ключей.
Дата создания документации: 18 декабря 2025 г.
Версия схемы: 1.0
