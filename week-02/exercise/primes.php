<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 02 - Exercise C: Prime Numbers
 */

/**
 * Checks whether a given integer is a prime number.
 */
function isPrime(int $n): bool
{
    if ($n < 2) {
        return false;
    }
    $limit = (int) sqrt($n);
    for ($i = 2; $i <= $limit; $i++) {
        if ($n % $i === 0) {
            return false;
        }
    }
    return true;
}

// Collect all prime numbers from 1 to 100
$primes = [];
for ($num = 1; $num <= 100; $num++) {
    if (isPrime($num)) {
        $primes[] = $num;
    }
}

$totalPrimes = count($primes);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Prime Numbers (1–100)</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f8fafc;
            color: #1e293b;
            padding: 32px 20px;
        }
        .container {
            max-width: 640px;
            margin: 0 auto;
            background: #fff;
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.06);
        }
        h1 {
            text-align: center;
            color: #0f172a;
        }
        .summary {
            text-align: center;
            margin-bottom: 20px;
            font-size: 1.05rem;
        }
        .grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 12px;
        }
        .prime-cell {
            background: #eff6ff;
            border: 1px solid #bfdbfe;
            color: #1e3a8a;
            padding: 14px;
            text-align: center;
            font-weight: 700;
            font-size: 1.1rem;
            border-radius: 8px;
        }
        .twin-prime {
            background: #fee2e2;
            border-color: #f87171;
            color: #b91c1c;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Prime Numbers from 1 to 100</h1>
        <p class="summary">
            Total primes found: <strong><?= $totalPrimes ?></strong>
            (Twin primes are highlighted in <span style="color: #b91c1c; font-weight: bold;">red</span>)
        </p>
        <div class="grid">
            <?php foreach ($primes as $p):
                // A prime p is part of a twin prime pair if p-2 or p+2 is also prime
                $isTwin = isPrime($p - 2) || isPrime($p + 2);
                $cellClass = $isTwin ? "prime-cell twin-prime" : "prime-cell";
            ?>
                <div class="<?= $cellClass ?>"><?= $p ?></div>
            <?php endforeach; ?>
        </div>
    </div>
</body>
</html>
