<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 03 - Exercise C: Login Form with Attempt Tracking
 */
session_start();

$validUser = "admin";
$validPass = "123456";
$maxAttempts = 3;

// Handle "Reset Attempts" action
if (isset($_GET['reset'])) {
    $_SESSION['attempts'] = 0;
    header('Location: login.php');
    exit;
}

if (!isset($_SESSION['attempts'])) {
    $_SESSION['attempts'] = 0;
}

$message = '';
$statusClass = '';
$isLocked = ($_SESSION['attempts'] >= $maxAttempts);

if ($_SERVER['REQUEST_METHOD'] === 'POST' && !$isLocked) {
    $username = trim($_POST['username'] ?? '');
    $password = $_POST['password'] ?? '';

    if ($username === $validUser && $password === $validPass) {
        $_SESSION['attempts'] = 0;
        $message = "Login successful! Welcome, " . htmlspecialchars($username) . ".";
        $statusClass = "success";
    } else {
        $_SESSION['attempts']++;
        $remaining = $maxAttempts - $_SESSION['attempts'];
        if ($remaining <= 0) {
            $isLocked = true;
            $message = "Account locked due to 3 failed login attempts.";
            $statusClass = "error";
        } else {
            $message = "Invalid credentials. Remaining attempts: {$remaining}.";
            $statusClass = "error";
        }
    }
} elseif ($isLocked) {
    $message = "Account is locked. Please click 'Reset Attempts' to try again.";
    $statusClass = "error";
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Form</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f1f5f9;
            color: #1e293b;
            padding: 40px 20px;
        }
        .container {
            max-width: 420px;
            margin: 0 auto;
            background: #fff;
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
        h1 { margin-top: 0; color: #0f172a; }
        .form-group { margin-bottom: 16px; }
        label { display: block; font-weight: 600; margin-bottom: 6px; }
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 1rem;
            box-sizing: border-box;
        }
        input:disabled { background: #e2e8f0; cursor: not-allowed; }
        button {
            width: 100%;
            background: #2563eb;
            color: #fff;
            border: none;
            padding: 12px;
            border-radius: 6px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
        }
        button:disabled { background: #94a3b8; cursor: not-allowed; }
        .msg {
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 16px;
        }
        .error { background: #fef2f2; border: 1px solid #fecaca; color: #b91c1c; }
        .success { background: #f0fdf4; border: 1px solid #bbf7d0; color: #166534; }
        .reset-link {
            display: inline-block;
            margin-top: 16px;
            color: #2563eb;
            text-decoration: none;
            font-weight: 600;
        }
        .reset-link:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Member Login</h1>
        <p>Failed attempts: <strong><?= $_SESSION['attempts'] ?> / <?= $maxAttempts ?></strong></p>

        <?php if ($message !== ''): ?>
            <div class="msg <?= $statusClass ?>"><?= htmlspecialchars($message) ?></div>
        <?php endif; ?>

        <form method="post" action="">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" <?= $isLocked ? 'disabled' : '' ?> required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" <?= $isLocked ? 'disabled' : '' ?> required>
            </div>
            <button type="submit" <?= $isLocked ? 'disabled' : '' ?>>Sign In</button>
        </form>

        <a class="reset-link" href="login.php?reset=1">Reset Attempts</a>
    </div>
</body>
</html>
