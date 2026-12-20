<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 02 - Exercise A: BMI Calculator
 */

// Primary test case
$height = 1.72; // meters
$weight = 65;   // kilograms

function getBmiCategory(float $bmi): string
{
    if ($bmi < 18.5) {
        return "Underweight";
    } elseif ($bmi < 25.0) {
        return "Normal weight";
    } elseif ($bmi < 30.0) {
        return "Overweight";
    } else {
        return "Obese";
    }
}

$bmi = round($weight / ($height * $height), 2);
$category = getBmiCategory($bmi);

// Bonus: multiple test cases
$testCases = [
    ["name" => "Person 1", "height" => 1.70, "weight" => 50],
    ["name" => "Person 2", "height" => 1.72, "weight" => 65],
    ["name" => "Person 3", "height" => 1.68, "weight" => 78],
    ["name" => "Person 4", "height" => 1.65, "weight" => 88],
];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BMI Calculator</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f8fafc;
            color: #1e293b;
            padding: 32px 20px;
        }
        .container {
            max-width: 720px;
            margin: 0 auto;
            background: #fff;
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.06);
        }
        h1, h2 {
            color: #0f172a;
        }
        .highlight-box {
            background: #eff6ff;
            border-left: 4px solid #2563eb;
            padding: 16px 20px;
            border-radius: 8px;
            margin-bottom: 24px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 12px;
        }
        th, td {
            border: 1px solid #cbd5e1;
            padding: 10px 12px;
            text-align: center;
        }
        th {
            background: #1e293b;
            color: #fff;
        }
        tr:nth-child(even) {
            background: #f1f5f9;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Body Mass Index (BMI) Calculator</h1>
        <div class="highlight-box">
            <p><strong>Height:</strong> <?= $height ?> m</p>
            <p><strong>Weight:</strong> <?= $weight ?> kg</p>
            <p><strong>Calculated BMI:</strong> <?= $bmi ?></p>
            <p><strong>Category:</strong> <?= htmlspecialchars($category) ?></p>
        </div>

        <h2>Test Cases Comparison</h2>
        <table>
            <thead>
                <tr>
                    <th>Case</th>
                    <th>Height (m)</th>
                    <th>Weight (kg)</th>
                    <th>BMI</th>
                    <th>Category</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($testCases as $case):
                    $caseBmi = round($case['weight'] / ($case['height'] * $case['height']), 2);
                    $caseCat = getBmiCategory($caseBmi);
                ?>
                    <tr>
                        <td><?= htmlspecialchars($case['name']) ?></td>
                        <td><?= $case['height'] ?></td>
                        <td><?= $case['weight'] ?></td>
                        <td><?= $caseBmi ?></td>
                        <td><?= htmlspecialchars($caseCat) ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </div>
</body>
</html>
