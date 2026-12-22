# SQL Project: Student Course Registration

Group SQL project (2 students) for the **Databases** course, Fall 2026.

## Group members

| Name | Student ID |
|---|---|
| Sarvar Rahimov | M2026201214 |
| Qureyş Qədirli | M2026201215 |

## DBMS used

**PostgreSQL**

## About the project

The university's Registration Office kept all course registration data in one large spreadsheet.
That caused repeated data, update errors and lost information.
This project replaces the spreadsheet with a relational database that is normalized to **3NF**.

## Database design

| Table | What it stores | Primary key |
|---|---|---|
| `departments` | Departments and their buildings | `dept_id` |
| `instructors` | Instructors and their department | `instructor_id` |
| `students` | Student names and emails | `student_id` |
| `student_phones` | Phone numbers, one per row | (`student_id`, `phone`) |
| `courses` | Courses with credits, department and instructor | `course_code` |
| `enrollments` | Which student took which course, when, and the grade | (`student_id`, `course_code`, `semester`) |

Students and courses have a many-to-many relationship through `enrollments`.

![ER diagram](er_diagram.png)

## Repository structure

```
sql-course-registration/
 |-- README.md           This file
 |-- normalization.pdf   Part 1: anomalies and the 1NF, 2NF and 3NF steps
 |-- er_diagram.png      Part 2: ER diagram of the final 3NF design
 |-- er_diagram.dbml     Source of the ER diagram (for dbdiagram.io)
 |-- schema.sql          Part 3: CREATE TABLE statements (keys and constraints)
 |-- data.sql            Part 4: sample data (INSERT statements)
 |-- queries.sql         Part 5: queries Q1–Q12
```

## How to run

Run the files on an **empty database**, in this order:

**`schema.sql` → `data.sql` → `queries.sql`**

1. `schema.sql` drops any old tables (`DROP TABLE IF EXISTS`) and creates all tables.
2. `data.sql` fills the tables with sample data.
3. `queries.sql` runs queries Q1–Q12.

### Commands

PostgreSQL must be installed and running. Run these in the repository folder:

```bash
createdb course_registration
psql -d course_registration -f schema.sql
psql -d course_registration -f data.sql
psql -d course_registration -f queries.sql
```

If your PostgreSQL needs a user name, add `-U postgres` to each command.

### Running it again

Q11 (`UPDATE`) and Q12 (`DELETE`) change the data. To get the same results again, run all three
files again from `schema.sql`. It deletes the old tables and their data, so the database does not
need to be created again.
