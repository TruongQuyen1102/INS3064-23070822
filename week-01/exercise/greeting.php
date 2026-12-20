<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 01 - Exercise C: Time-based Greeting
 */

// Get current hour in 24-hour format (0 to 23)
$hour = (int) date("G");
$fullTime = date("H:i:s");

// Determine greeting and background theme based on the hour
if ($hour >= 5 && $hour <= 11) {
    $greeting = "Good Morning! ☀️";
    $bgColor = "#fef08a"; // Soft yellow
    $textColor = "#713f12";
} elseif ($hour >= 12 && $hour <= 17) {
    $greeting = "Good Afternoon! 🌤️";
    $bgColor = "#fed7aa"; // Warm orange
    $textColor = "#7c2d12";
} elseif ($hour >= 18 && $hour <= 21) {
    $greeting = "Good Evening! 🌅";
    $bgColor = "#e9d5ff"; // Soft purple
    $textColor = "#581c87";
} else {
    $greeting = "Good Night! 🌙";
    $bgColor = "#1e293b"; // Dark blue
    $textColor = "#f8fafc";
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Time-based Greeting</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: <?php echo $bgColor; ?>;
            color: <?php echo $textColor; ?>;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            transition: background-color 0.3s ease;
        }
        .greeting-box {
            text-align: center;
            padding: 40px 50px;
            border-radius: 16px;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(8px);
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
        }
        h1 {
            font-size: 2.5rem;
            margin-bottom: 12px;
        }
        p {
            font-size: 1.1rem;
            margin: 6px 0;
        }
    </style>
</head>
<body>
    <div class="greeting-box">
        <h1><?php echo $greeting; ?></h1>
        <p>Current Hour (24h): <strong><?php echo $hour; ?></strong></p>
        <p>Server Time: <?php echo $fullTime; ?></p>
    </div>
</body>
</html>
