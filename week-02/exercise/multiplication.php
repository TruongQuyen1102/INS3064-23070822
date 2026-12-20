<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 02 - Exercise B: Multiplication Table
 */

$max = 9;

// Helper to check if a number is a perfect square
function isPerfectSquare(int $num): bool
{
    $root = (int) sqrt($num);
    return $root * $root === $num;
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Multiplication Table (2–9)</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f8fafc;
            padding: 32px 20px;
            color: #1e293b;
        }
        .container {
            max-width: 960px;
            margin: 0 auto;
            background: #fff;
            padding: 24px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.06);
        }
        h1 {
            text-align: center;
            color: #0f172a;
        }
        .legend {
            text-align: center;
            margin-bottom: 16px;
            font-size: 0.9rem;
        }
        .legend span {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 4px;
            margin: 0 6px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            border: 1px solid #cbd5e1;
            padding: 10px 8px;
            text-align: center;
            font-size: 0.95rem;
        }
        th {
            background: #1d4ed8;
            color: #fff;
        }
        tbody tr:nth-child(even) {
            background-color: #f1f5f9;
        }
        .mult-ten {
            background-color: #fef08a !important;
            font-weight: 600;
        }
        .perfect-sq {
            background-color: #bbf7d0 !important;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Multiplication Table (2 to <?= $max ?>)</h1>
        <div class="legend">
            <span class="mult-ten">Multiple of 10</span>
            <span class="perfect-sq">Perfect Square</span>
        </div>
        <table>
            <thead>
                <tr>
                    <th>×</th>
                    <?php for ($col = 2; $col <= $max; $col++): ?>
                        <th><?= $col ?></th>
                    <?php endfor; ?>
                </tr>
            </thead>
            <tbody>
                <?php for ($row = 1; $row <= 10; $row++): ?>
                    <tr>
                        <th><?= $row ?></th>
                        <?php for ($col = 2; $col <= $max; $col++):
                            $result = $row * $col;
                            $class = "";
                            if ($result % 10 === 0) {
                                $class = "mult-ten";
                            } elseif (isPerfectSquare($result)) {
                                $class = "perfect-sq";
                            }
                        ?>
                            <td class="<?= $class ?>"><?= "{$col} × {$row} = {$result}" ?></td>
                        <?php endfor; ?>
                    </tr>
                <?php endfor; ?>
            </tbody>
        </table>
    </div>
</body>
</html>
