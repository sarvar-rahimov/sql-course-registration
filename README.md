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

## Repository structure

```
sql-course-registration/
 |-- README.md           This file
 |-- normalization.pdf   Part 1: anomalies and the 1NF, 2NF and 3NF steps
 |-- er_diagram.png      Part 2: ER diagram of the final 3NF design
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

`schema.sql` starts with `DROP TABLE IF EXISTS`, so the whole sequence can be run more than once.

### Commands (PostgreSQL)

```bash
createdb course_registration
psql -d course_registration -f schema.sql
psql -d course_registration -f data.sql
psql -d course_registration -f queries.sql
```
