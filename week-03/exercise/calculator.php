<?php
/*
 * Name: Truong My Quyen
 * Student ID: 23070822
 * Assignment: Week 03 - Exercise B: Calculator Form
 */

$num1 = '';
$num2 = '';
$operation = '+';
$error = '';
$equation = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $num1 = trim($_POST['num1'] ?? '');
    $num2 = trim($_POST['num2'] ?? '');
    $operation = $_POST['operation'] ?? '+';

    if (!is_numeric($num1) || !is_numeric($num2)) {
        $error = "Both inputs must be valid numeric values.";
    } else {
        $a = (float) $num1;
        $b = (float) $num2;

        switch ($operation) {
            case '+':
                $result = $a + $b;
                $equation = "{$a} + {$b} = {$result}";
                break;
            case '-':
                $result = $a - $b;
                $equation = "{$a} − {$b} = {$result}";
                break;
            case '*':
                $result = $a * $b;
                $equation = "{$a} × {$b} = {$result}";
                break;
            case '/':
                if ($b == 0.0) {
                    $error = "Cannot divide by zero.";
                } else {
                    $result = $a / $b;
                    $equation = "{$a} ÷ {$b} = " . round($result, 4);
                }
                break;
            default:
                $error = "Invalid operation selected.";
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PHP Calculator Form</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f1f5f9;
            color: #1e293b;
            padding: 40px 20px;
        }
        .container {
            max-width: 460px;
            margin: 0 auto;
            background: #fff;
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
        h1 { margin-top: 0; color: #0f172a; }
        .form-group { margin-bottom: 16px; }
        label { display: block; font-weight: 600; margin-bottom: 6px; }
        input[type="text"], select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 1rem;
            box-sizing: border-box;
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
        .error {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #b91c1c;
            padding: 12px;
            border-radius: 8px;
            margin-top: 18px;
        }
        .result {
            background: #eff6ff;
            border: 1px solid #bfdbfe;
            color: #1e3a8a;
            padding: 16px;
            border-radius: 8px;
            margin-top: 18px;
            font-size: 1.25rem;
            font-weight: 700;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Web Calculator</h1>
        <form method="post" action="">
            <div class="form-group">
                <label for="num1">Number 1</label>
                <input type="text" id="num1" name="num1" value="<?= htmlspecialchars($num1) ?>" placeholder="e.g. 15">
            </div>
            <div class="form-group">
                <label for="operation">Operation</label>
                <select id="operation" name="operation">
                    <option value="+" <?= $operation === '+' ? 'selected' : '' ?>>+ (Add)</option>
                    <option value="-" <?= $operation === '-' ? 'selected' : '' ?>>− (Subtract)</option>
                    <option value="*" <?= $operation === '*' ? 'selected' : '' ?>>× (Multiply)</option>
                    <option value="/" <?= $operation === '/' ? 'selected' : '' ?>>÷ (Divide)</option>
                </select>
            </div>
            <div class="form-group">
                <label for="num2">Number 2</label>
                <input type="text" id="num2" name="num2" value="<?= htmlspecialchars($num2) ?>" placeholder="e.g. 7">
            </div>
            <button type="submit">Calculate</button>
        </form>

        <?php if ($error !== ''): ?>
            <div class="error"><?= htmlspecialchars($error) ?></div>
        <?php elseif ($equation !== ''): ?>
            <div class="result"><?= htmlspecialchars($equation) ?></div>
        <?php endif; ?>
    </div>
</body>
</html>
