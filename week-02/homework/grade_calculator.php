<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 02 - Homework 02: Student Grade Calculator
 */

// Student dataset (indexed array of associative arrays), including edge cases
$students = [
    [
        'name' => 'Nguyen Van An',
        'scores' => [85, 92, 78, 90]
    ],
    [
        'name' => 'Tran Thi Bich',
        'scores' => [100, 100, 100, 100] // Edge case: perfect 100 on all tests
    ],
    [
        'name' => 'Le Hoang Cuong',
        'scores' => [75, 75, 75, 75]     // Edge case: all identical scores
    ],
    [
        'name' => 'Pham Minh Duc',
        'scores' => [0, 0, 0, 0]         // Edge case: all 0s
    ],
    [
        'name' => 'Hoang Thu Ha',
        'scores' => [90, 90, 90, 90]     // Edge case: exact boundary 90.0 -> A
    ],
    [
        'name' => 'Vu Quang Huy',
        'scores' => [62, 58, 70, 66]
    ]
];

/**
 * Calculates the arithmetic mean of an array of numeric scores.
 */
function calculateAverage(array $scores): float
{
    $count = count($scores);
    if ($count === 0) {
        return 0.0;
    }
    $sum = 0;
    for ($i = 0; $i < $count; $i++) {
        $sum += $scores[$i];
    }
    return round($sum / $count, 1);
}

/**
 * Assigns a letter grade based on the numeric average.
 */
function assignGrade(float $average): string
{
    if ($average >= 90) {
        return 'A';
    } elseif ($average >= 80) {
        return 'B';
    } elseif ($average >= 70) {
        return 'C';
    } elseif ($average >= 60) {
        return 'D';
    } else {
        return 'F';
    }
}

// Compute statistics for each student
$results = [];
foreach ($students as $student) {
    $scores = $student['scores'];
    $average = calculateAverage($scores);
    $highest = max($scores);
    $lowest = min($scores);
    $grade = assignGrade($average);

    $results[] = [
        'name' => $student['name'],
        'scores' => $scores,
        'average' => $average,
        'highest' => $highest,
        'lowest' => $lowest,
        'grade' => $grade
    ];
}

// Sort results by average score in descending order
usort($results, function (array $a, array $b): int {
    return $b['average'] <=> $a['average'];
});
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Grade Calculator</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f1f5f9;
            color: #1e293b;
            padding: 36px 20px;
            margin: 0;
        }
        .container {
            max-width: 900px;
            margin: 0 auto;
            background: #ffffff;
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);
        }
        h1 {
            color: #0f172a;
            margin-top: 0;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 16px;
        }
        th, td {
            border: 1px solid #cbd5e1;
            padding: 12px 14px;
            text-align: center;
        }
        th {
            background: #1e293b;
            color: #ffffff;
        }
        td.left {
            text-align: left;
        }
        tbody tr:nth-child(even) {
            background: #f8fafc;
        }
        .grade-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 999px;
            font-weight: 700;
            color: #ffffff;
        }
        .grade-a { background-color: #16a34a; }
        .grade-b { background-color: #2563eb; }
        .grade-c { background-color: #ca8a04; }
        .grade-d { background-color: #ea580c; }
        .grade-f { background-color: #dc2626; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Student Grade Calculator</h1>
        <p>Students are ranked from highest to lowest average score.</p>
        <table>
            <thead>
                <tr>
                    <th>Rank</th>
                    <th>Name</th>
                    <th>Scores</th>
                    <th>Average</th>
                    <th>Highest</th>
                    <th>Lowest</th>
                    <th>Grade</th>
                </tr>
            </thead>
            <tbody>
                <?php $rank = 1; ?>
                <?php foreach ($results as $row):
                    $gradeClass = match ($row['grade']) {
                        'A' => 'grade-a',
                        'B' => 'grade-b',
                        'C' => 'grade-c',
                        'D' => 'grade-d',
                        default => 'grade-f',
                    };
                ?>
                    <tr>
                        <td><?= $rank++ ?></td>
                        <td class="left"><?= htmlspecialchars($row['name']) ?></td>
                        <td><?= implode(', ', $row['scores']) ?></td>
                        <td><strong><?= number_format($row['average'], 1) ?></strong></td>
                        <td><?= $row['highest'] ?></td>
                        <td><?= $row['lowest'] ?></td>
                        <td>
                            <span class="grade-badge <?= $gradeClass ?>">
                                <?= $row['grade'] ?>
                            </span>
                        </td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    </div>
</body>
</html>
