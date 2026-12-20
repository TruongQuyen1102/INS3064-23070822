# Week 02 — Exercise 02: Programming with PHP

## Task
Practice PHP variables, conditionals, nested loops, and custom functions through BMI, multiplication table, and prime number scripts.

## Files
| File | Purpose |
|---|---|
| `bmi.php` | Exercise A: BMI calculator and category classification with test cases |
| `multiplication.php` | Exercise B: Multiplication table (2-9) with highlighted multiples of 10 and perfect squares |
| `primes.php` | Exercise C (Bonus): Prime numbers from 1 to 100 in a 5-column grid with twin primes highlighted |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open `http://localhost/INS3064-23070822/week-02/exercise/bmi.php` (and `multiplication.php`, `primes.php`).

## What I built
- Three interactive PHP scripts covering conditionals, nested loops, and prime checking.

## What I learned
- Applying arithmetic operators and if/elseif/else chains in PHP.
- Generating HTML tables with nested for loops.
- Writing reusable functions, associative arrays, and sorting with usort().

## Problems and how I solved them
- Handled twin prime detection cleanly by reusing `isPrime($p - 2) || isPrime($p + 2)`.

## Demo video
https://youtu.be/TabdruToRxU
