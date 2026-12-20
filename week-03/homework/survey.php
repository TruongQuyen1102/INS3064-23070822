<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 03 - Homework 03: Page 2 - Survey Form
 */
session_start();

// Ensure registration step was completed first
if (!isset($_SESSION['registration'])) {
    header('Location: register.php');
    exit;
}

$languages = ['PHP', 'JavaScript', 'Python', 'Java', 'C++', 'Other'];
$levels = ['Beginner', 'Intermediate', 'Advanced'];
$interestOptions = [
    'Web Development',
    'Mobile Apps',
    'Data Science',
    'Cybersecurity',
    'AI/ML',
    'Cloud Computing'
];

$favoriteLang = '';
$experience = '';
$interests = [];
$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $favoriteLang = $_POST['favorite_language'] ?? '';
    $experience = $_POST['experience_level'] ?? '';
    $interests = $_POST['interests'] ?? [];

    if (!in_array($favoriteLang, $languages, true)) {
        $errors['favorite_language'] = "Please select your favorite programming language.";
    }

    if (!in_array($experience, $levels, true)) {
        $errors['experience_level'] = "Please select your experience level.";
    }

    if (!is_array($interests) || count($interests) < 1) {
        $errors['interests'] = "Please select at least one area of interest.";
    }

    if (empty($errors)) {
        $_SESSION['survey'] = [
            'favorite_language' => $favoriteLang,
            'experience_level' => $experience,
            'interests' => $interests
        ];
        header('Location: summary.php');
        exit;
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Step 2: Developer Survey</title>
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
        .form-group { margin-bottom: 18px; }
        label.field-label { display: block; font-weight: 600; margin-bottom: 8px; }
        select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 1rem;
        }
        .option-list label {
            display: block;
            margin-bottom: 6px;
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
        }
        button:hover { background: #1d4ed8; }
    </style>
</head>
<body>
    <div class="card">
        <span class="step-badge">Step 2 of 3</span>
        <h1>Developer Survey</h1>
        <p>Welcome, <strong><?= htmlspecialchars($_SESSION['registration']['full_name']) ?></strong>! Tell us about your tech interests.</p>

        <form method="post" action="">
            <div class="form-group">
                <label class="field-label" for="favorite_language">Favorite Programming Language</label>
                <select id="favorite_language" name="favorite_language" required>
                    <option value="">-- Choose a language --</option>
                    <?php foreach ($languages as $lang): ?>
                        <option value="<?= $lang ?>" <?= $favoriteLang === $lang ? 'selected' : '' ?>><?= $lang ?></option>
                    <?php endforeach; ?>
                </select>
                <?php if (isset($errors['favorite_language'])): ?>
                    <div class="inline-error"><?= htmlspecialchars($errors['favorite_language']) ?></div>
                <?php endif; ?>
            </div>

            <div class="form-group">
                <label class="field-label">Experience Level</label>
                <div class="option-list">
                    <?php foreach ($levels as $lvl): ?>
                        <label>
                            <input type="radio" name="experience_level" value="<?= $lvl ?>" <?= $experience === $lvl ? 'checked' : '' ?> required>
                            <?= $lvl ?>
                        </label>
                    <?php endforeach; ?>
                </div>
                <?php if (isset($errors['experience_level'])): ?>
                    <div class="inline-error"><?= htmlspecialchars($errors['experience_level']) ?></div>
                <?php endif; ?>
            </div>

            <div class="form-group">
                <label class="field-label">Interests (select at least 1)</label>
                <div class="option-list">
                    <?php foreach ($interestOptions as $opt): ?>
                        <label>
                            <input type="checkbox" name="interests[]" value="<?= $opt ?>" <?= in_array($opt, $interests, true) ? 'checked' : '' ?>>
                            <?= $opt ?>
                        </label>
                    <?php endforeach; ?>
                </div>
                <?php if (isset($errors['interests'])): ?>
                    <div class="inline-error"><?= htmlspecialchars($errors['interests']) ?></div>
                <?php endif; ?>
            </div>

            <button type="submit">Complete &amp; View Summary →</button>
        </form>
    </div>
</body>
</html>
