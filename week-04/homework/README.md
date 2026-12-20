# Week 04 — Homework 04: University Course Registration Database

## Task
Design and seed a 6-table relational database (university_db) for departments, semesters, instructors, students, courses, and enrollments.

## Files
| File | Purpose |
|---|---|
| `university_db.sql` | Idempotent SQL script creating 6 tables with constraints and realistic sample data |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Import or run `university_db.sql` in phpMyAdmin.

## What I built
- A 6-table `university_db` schema with composite unique enrollment constraints and 12 sample enrollments.

## What I learned
- Designing relational tables with appropriate MySQL data types and constraints.
- Defining primary keys, foreign keys with ON DELETE/ON UPDATE actions, and UNIQUE/CHECK rules.
- Writing idempotent SQL scripts that run cleanly from top to bottom in phpMyAdmin.

## Problems and how I solved them
- Used `ENGINE=InnoDB` and `DROP DATABASE IF EXISTS` to guarantee clean re-runs.

## Demo video
https://youtu.be/DwG4kQ36pL4
