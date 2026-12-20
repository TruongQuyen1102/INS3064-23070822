<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 03 - Homework 03: Page 3 - Summary Page
 */
session_start();

// Handle Start Over action
if (isset($_GET['action']) && $_GET['action'] === 'reset') {
    session_unset();
    session_destroy();
    header('Location: register.php');
    exit;
}

// Require both registration and survey session data
if (!isset($_SESSION['registration']) || !isset($_SESSION['survey'])) {
    header('Location: register.php');
    exit;
}

$reg = $_SESSION['registration'];
$survey = $_SESSION['survey'];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Step 3: Summary</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f1f5f9;
            color: #1e293b;
            padding: 36px 20px;
            margin: 0;
        }
        .card {
            max-width: 600px;
            margin: 0 auto;
            background: #fff;
            padding: 28px 32px;
            border-radius: 12px;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);
        }
        .step-badge {
            display: inline-block;
            background: #dcfce7;
            color: #166534;
            font-size: 0.8rem;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 999px;
            margin-bottom: 8px;
        }
        h1 { margin-top: 0; color: #0f172a; }
        .thank-you {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            color: #166534;
            padding: 14px 18px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        h2 {
            font-size: 1.15rem;
            color: #1e3a8a;
            border-bottom: 2px solid #e2e8f0;
            padding-bottom: 6px;
            margin-top: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        td {
            padding: 8px 6px;
            border-bottom: 1px solid #f1f5f9;
        }
        td.label {
            font-weight: 600;
            width: 42%;
            color: #475569;
        }
        .btn-reset {
            display: inline-block;
            margin-top: 24px;
            background: #dc2626;
            color: #fff;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: 600;
        }
        .btn-reset:hover { background: #b91c1c; }
    </style>
</head>
<body>
    <div class="card">
        <span class="step-badge">Step 3 of 3 — Complete</span>
        <h1>Registration &amp; Survey Summary</h1>

        <div class="thank-you">
            <strong>Thank you, <?= htmlspecialchars($reg['full_name']) ?>!</strong>
            Your registration and survey responses have been recorded.
        </div>

        <h2>Registration Details</h2>
        <table>
            <tr>
                <td class="label">Full Name</td>
                <td><?= htmlspecialchars($reg['full_name']) ?></td>
            </tr>
            <tr>
                <td class="label">Email</td>
                <td><?= htmlspecialchars($reg['email']) ?></td>
            </tr>
            <tr>
                <td class="label">Age</td>
                <td><?= htmlspecialchars((string)$reg['age']) ?></td>
            </tr>
            <tr>
                <td class="label">Gender</td>
                <td><?= htmlspecialchars($reg['gender']) ?></td>
            </tr>
        </table>

        <h2>Survey Responses</h2>
        <table>
            <tr>
                <td class="label">Favorite Language</td>
                <td><?= htmlspecialchars($survey['favorite_language']) ?></td>
            </tr>
            <tr>
                <td class="label">Experience Level</td>
                <td><?= htmlspecialchars($survey['experience_level']) ?></td>
            </tr>
            <tr>
                <td class="label">Interests</td>
                <td><?= htmlspecialchars(implode(', ', $survey['interests'])) ?></td>
            </tr>
        </table>

        <a class="btn-reset" href="summary.php?action=reset">Start Over</a>
    </div>
</body>
</html>
