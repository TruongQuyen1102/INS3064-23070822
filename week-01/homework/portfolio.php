<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 01 - Homework 01: Personal Portfolio
 */

// Personal information variables
$fullName = "Truong My Quyen";
$studentId = "23070822";
$major = "Management Information Systems (INS3064)";
$university = "International School - Vietnam National University, Hanoi";
$bio = "I am an undergraduate student passionate about web development and database design. "
     . "Currently, I am learning PHP and MySQL to build dynamic, data-driven web applications. "
     . "I enjoy solving practical problems through clean code and thoughtful user interfaces.";

// Education history (at least 2 entries)
$education = [
    [
        "period" => "2023 – Present",
        "school" => $university,
        "degree" => "Bachelor of Science in " . $major
    ],
    [
        "period" => "2020 – 2023",
        "school" => "High School",
        "degree" => "High School Diploma"
    ]
];

// Technical skills (at least 4) with self-assessed proficiency
$skills = [
    ["name" => "HTML & CSS", "level" => "Intermediate"],
    ["name" => "PHP ", "level" => "Beginner"],
    ["name" => "MySQL / Relational Databases", "level" => "Beginner"],
    ["name" => "Git & GitHub", "level" => "Intermediate"],
    ["name" => "JavaScript", "level" => "Beginner"]
];

// Hobbies / interests (at least 3)
$hobbies = [
    "Building small web projects",
    "Reading software engineering articles",
    "Playing badminton with friends",
    "Listening to lo-fi music while coding"
];

// Dynamic timestamp using date()
$lastUpdated = date("d M Y, H:i");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($fullName) ?> — Portfolio</title>
    <style>
        :root {
            --primary: #1d4ed8;
            --primary-dark: #1e3a8a;
            --bg: #f1f5f9;
            --card-bg: #ffffff;
            --text: #1e293b;
            --muted: #64748b;
            --border: #e2e8f0;
        }
        * {
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--bg);
            color: var(--text);
            line-height: 1.6;
            margin: 0;
            padding: 0;
        }
        header {
            background: linear-gradient(135deg, var(--primary-dark), var(--primary));
            color: #ffffff;
            padding: 40px 20px;
            text-align: center;
        }
        .avatar-placeholder {
            width: 110px;
            height: 110px;
            margin: 0 auto 16px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            border: 3px solid #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
        }
        header h1 {
            margin: 0;
            font-size: 2rem;
        }
        header p {
            margin: 6px 0 0;
            opacity: 0.9;
        }
        main {
            max-width: 860px;
            margin: -24px auto 40px;
            padding: 0 20px;
        }
        .card {
            background: var(--card-bg);
            border-radius: 12px;
            padding: 24px 28px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(15, 23, 42, 0.06);
            border: 1px solid var(--border);
        }
        .card h2 {
            color: var(--primary-dark);
            margin-top: 0;
            border-bottom: 2px solid var(--border);
            padding-bottom: 8px;
            font-size: 1.3rem;
        }
        .edu-item {
            margin-bottom: 14px;
            padding-left: 14px;
            border-left: 3px solid var(--primary);
        }
        .edu-period {
            font-size: 0.85rem;
            color: var(--primary);
            font-weight: 600;
        }
        .skills-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 12px;
        }
        .skill-item {
            background: #f8fafc;
            border: 1px solid var(--border);
            border-radius: 8px;
            padding: 12px 14px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .badge {
            font-size: 0.8rem;
            padding: 3px 10px;
            border-radius: 999px;
            font-weight: 600;
            background: #dbeafe;
            color: var(--primary-dark);
        }
        ul.hobbies {
            list-style: none;
            padding: 0;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 10px;
        }
        ul.hobbies li {
            background: #f8fafc;
            padding: 10px 14px;
            border-radius: 8px;
            border: 1px solid var(--border);
        }
        footer {
            text-align: center;
            color: var(--muted);
            font-size: 0.9rem;
            padding: 20px;
            border-top: 1px solid var(--border);
            background: #ffffff;
        }
    </style>
</head>
<body>
    <header>
        <div class="avatar-placeholder" aria-label="Profile photo placeholder">👤</div>
        <h1><?= htmlspecialchars($fullName) ?></h1>
        <p><?= htmlspecialchars("Student ID: " . $studentId . " | " . $university) ?></p>
    </header>

    <main>
        <section class="card">
            <h2>About Me</h2>
            <p><?= htmlspecialchars($bio) ?></p>
        </section>

        <section class="card">
            <h2>Education History</h2>
            <?php foreach ($education as $edu): ?>
                <div class="edu-item">
                    <div class="edu-period"><?= htmlspecialchars($edu["period"]) ?></div>
                    <div><strong><?= htmlspecialchars($edu["school"]) ?></strong></div>
                    <div><?= htmlspecialchars($edu["degree"]) ?></div>
                </div>
            <?php endforeach; ?>
        </section>

        <section class="card">
            <h2>Technical Skills</h2>
            <div class="skills-grid">
                <?php foreach ($skills as $skill): ?>
                    <div class="skill-item">
                        <span><?= htmlspecialchars($skill["name"]) ?></span>
                        <span class="badge"><?= htmlspecialchars($skill["level"]) ?></span>
                    </div>
                <?php endforeach; ?>
            </div>
        </section>

        <section class="card">
            <h2>Hobbies &amp; Interests</h2>
            <ul class="hobbies">
                <?php foreach ($hobbies as $hobby): ?>
                    <li><?= htmlspecialchars($hobby) ?></li>
                <?php endforeach; ?>
            </ul>
        </section>
    </main>

    <footer>
        <p><?= "Portfolio of {$fullName} ({$studentId})" ?></p>
        <p>Last updated: <?= $lastUpdated ?></p>
    </footer>
</body>
</html>
