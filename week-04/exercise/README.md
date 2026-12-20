# Week 04 — Exercise 04: Introduction to MySQL

## Task
Create relational schemas and seed data for student_management, shop_db, and library_db.

## Files
| File | Purpose |
|---|---|
| `session04_exercise.sql` | Exercises A, B, and C: Student, Shop, and Library database schemas + seed data |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Import or paste `session04_exercise.sql` into phpMyAdmin SQL tab and execute.

## What I built
- Three complete MySQL databases with InnoDB foreign keys and sample records.

## What I learned
- Designing relational tables with appropriate MySQL data types and constraints.
- Defining primary keys, foreign keys with ON DELETE/ON UPDATE actions, and UNIQUE/CHECK rules.
- Writing idempotent SQL scripts that run cleanly from top to bottom in phpMyAdmin.

## Problems and how I solved them
- Ordered `CREATE TABLE` statements by dependency so foreign keys resolve without errors.

## Demo video
https://youtu.be/jV3wU15THmk
