<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 01 - Exercise B: Personal Info Page
 */

// Store personal details in PHP variables
$name = "Truong My Quyen";
$age = 21;
$hobbies = [
    "Web Development",
    "Photography",
    "Reading Tech Blogs",
    "Playing Badminton"
];

// Get current date and time using date()
$currentDate = date("l, d M Y");
$currentTime = date("H:i:s");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Personal Info</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f9;
            color: #333;
            margin: 0;
            padding: 40px 20px;
        }
        .card {
            max-width: 600px;
            margin: 0 auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        }
        h1 {
            color: #2c3e50;
            border-bottom: 2px solid #3498db;
            padding-bottom: 10px;
        }
        .info-row {
            margin: 12px 0;
            font-size: 1.05rem;
        }
        ul {
            background: #f8fafc;
            padding: 15px 35px;
            border-radius: 8px;
            border-left: 4px solid #3498db;
        }
        li {
            margin: 6px 0;
        }
        .timestamp {
            margin-top: 24px;
            font-size: 0.9rem;
            color: #64748b;
            border-top: 1px solid #e2e8f0;
            padding-top: 12px;
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>Personal Information</h1>
        <section>
            <div class="info-row"><strong>Name:</strong> <?php echo htmlspecialchars($name); ?></div>
            <div class="info-row"><strong>Age:</strong> <?php echo $age; ?> years old</div>

            <h2>My Hobbies</h2>
            <ul>
                <?php foreach ($hobbies as $hobby): ?>
                    <li><?php echo htmlspecialchars($hobby); ?></li>
                <?php endforeach; ?>
            </ul>
        </section>
        <div class="timestamp">
            <p><strong>Current Date:</strong> <?php echo $currentDate; ?></p>
            <p><strong>Current Time:</strong> <?php echo $currentTime; ?></p>
        </div>
    </div>
</body>
</html>
