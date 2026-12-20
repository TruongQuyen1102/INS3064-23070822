# Week 02 — Homework 02: Student Grade Calculator

## Task
Process student score arrays, calculate averages/min/max, assign letter grades, sort descending, and render a color-coded HTML table.

## Files
| File | Purpose |
|---|---|
| `grade_calculator.php` | Student grade calculator with custom functions, edge cases, and ranked HTML table |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open `http://localhost/INS3064-23070822/week-02/homework/grade_calculator.php`.

## What I built
- A grade calculator handling edge cases (all 0s, all 100s, identical scores, boundary 90.0).

## What I learned
- Applying arithmetic operators and if/elseif/else chains in PHP.
- Generating HTML tables with nested for loops.
- Writing reusable functions, associative arrays, and sorting with usort().

## Problems and how I solved them
- Used `usort()` with spaceship operator `<=>` to sort students by average score descending.

## Demo video
https://youtu.be/AcaXTfUYcQY
