<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 03 - Homework 03: Page 1 - Registration Form
 */
session_start();

$fullName = '';
$email = '';
$age = '';
$gender = '';
$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $fullName = trim($_POST['full_name'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';
    $confirmPassword = $_POST['confirm_password'] ?? '';
    $age = trim($_POST['age'] ?? '');
    $gender = $_POST['gender'] ?? '';

    if ($fullName === '') {
        $errors['full_name'] = "Full Name is required.";
    }

    if ($email === '') {
        $errors['email'] = "Email is required.";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors['email'] = "Please enter a valid email address.";
    }

    if (strlen($password) < 6) {
        $errors['password'] = "Password must be at least 6 characters long.";
    }

    if ($confirmPassword !== $password) {
        $errors['confirm_password'] = "Passwords do not match.";
    }

    if ($age === '' || !filter_var($age, FILTER_VALIDATE_INT) || (int)$age < 10 || (int)$age > 100) {
        $errors['age'] = "Age must be a whole number between 10 and 100.";
    }

    if (!in_array($gender, ['Male', 'Female', 'Other'], true)) {
        $errors['gender'] = "Please select a gender.";
    }

    // If validation passes, save in session and redirect to survey.php
    if (empty($errors)) {
        $_SESSION['registration'] = [
            'full_name' => $fullName,
            'email' => $email,
            'age' => (int) $age,
            'gender' => $gender
        ];
        header('Location: survey.php');
        exit;
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Step 1: Registration</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f1f5f9;
            color: #1e293b;
            padding: 36px 20px;
            margin: 0;
        }
        .card {
            max-width: 540px;
            margin: 0 auto;
            background: #fff;
            padding: 28px 32px;
            border-radius: 12px;
            box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);
        }
        .step-badge {
            display: inline-block;
            background: #dbeafe;
            color: #1e40af;
            font-size: 0.8rem;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 999px;
            margin-bottom: 8px;
        }
        h1 { margin-top: 0; color: #0f172a; }
        .form-group { margin-bottom: 16px; }
        label.field-label { display: block; font-weight: 600; margin-bottom: 6px; }
        input[type="text"], input[type="email"], input[type="password"], input[type="number"] {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 1rem;
            box-sizing: border-box;
        }
        .radio-group label {
            margin-right: 16px;
            font-weight: normal;
        }
        .inline-error {
            color: #dc2626;
            font-size: 0.875rem;
            margin-top: 4px;
        }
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
            margin-top: 8px;
        }
        button:hover { background: #1d4ed8; }
    </style>
</head>
<body>
    <div class="card">
        <span class="step-badge">Step 1 of 3</span>
        <h1>User Registration</h1>
        <form method="post" action="" novalidate>
            <div class="form-group">
                <label class="field-label" for="full_name">Full Name</label>
                <input type="text" id="full_name" name="full_name" value="<?= htmlspecialchars($fullName) ?>" required>
                <?php if (isset($errors['full_name'])): ?>
                    <div class="inline-error"><?= htmlspecialchars($errors['full_name']) ?></div>
                <?php endif; ?>
            </div>

            <div class="form-group">
                <label class="field-label" for="email">Email</label>
                <input type="email" id="email" name="email" value="<?= htmlspecialchars($email) ?>" required>
                <?php if (isset($errors['email'])): ?>
                    <div class="inline-error"><?= htmlspecialchars($errors['email']) ?></div>
                <?php endif; ?>
            </div>

            <div class="form-group">
                <label class="field-label" for="password">Password (min 6 characters)</label>
                <input type="password" id="password" name="password" minlength="6" required>
                <?php if (isset($errors['password'])): ?>
                    <div class="inline-error"><?= htmlspecialchars($errors['password']) ?></div>
                <?php endif; ?>
            </div>

            <div class="form-group">
                <label class="field-label" for="confirm_password">Confirm Password</label>
                <input type="password" id="confirm_password" name="confirm_password" required>
                <?php if (isset($errors['confirm_password'])): ?>
                    <div class="inline-error"><?= htmlspecialchars($errors['confirm_password']) ?></div>
                <?php endif; ?>
            </div>

            <div class="form-group">
                <label class="field-label" for="age">Age (10–100)</label>
                <input type="number" id="age" name="age" min="10" max="100" value="<?= htmlspecialchars($age) ?>" required>
                <?php if (isset($errors['age'])): ?>
                    <div class="inline-error"><?= htmlspecialchars($errors['age']) ?></div>
                <?php endif; ?>
            </div>

            <div class="form-group">
                <label class="field-label">Gender</label>
                <div class="radio-group">
                    <?php foreach (['Male', 'Female', 'Other'] as $option): ?>
                        <label>
                            <input type="radio" name="gender" value="<?= $option ?>" <?= $gender === $option ? 'checked' : '' ?> required>
                            <?= $option ?>
                        </label>
                    <?php endforeach; ?>
                </div>
                <?php if (isset($errors['gender'])): ?>
                    <div class="inline-error"><?= htmlspecialchars($errors['gender']) ?></div>
                <?php endif; ?>
            </div>

            <button type="submit">Next: Survey →</button>
        </form>
    </div>
</body>
</html>
