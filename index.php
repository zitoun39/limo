<?php
// index.php - login page
session_start();
require_once __DIR__ . '/includes/db_connection.php';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = $_POST['username'] ?? '';
    $password = $_POST['password'] ?? '';
    if (!$email || !$password) {
        $error = "الرجاء إدخال اسم المستخدم وكلمة المرور";
    } else {
        $stmt = $pdo->prepare("SELECT id, name, email, password_hash, role FROM users WHERE email = ? OR name = ? LIMIT 1");
        $stmt->execute([$email, $email]);
        $user = $stmt->fetch();
        if ($user && password_verify($password, $user['password_hash'])) {
            $_SESSION['user_id'] = $user['id'];
            $_SESSION['user_name'] = $user['name'];
            header('Location: dashboard.php');
            exit;
        } else {
            $error = "اسم المستخدم أو كلمة المرور غير صحيحة";
        }
    }
}
?>
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <title>تسجيل الدخول - LIMS</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<div class="login-container">
    <h2>تسجيل الدخول</h2>
    <?php if (!empty($error)): ?>
        <div class="error"><?= htmlspecialchars($error) ?></div>
    <?php endif; ?>
    <form method="post" action="">
        <label>اسم المستخدم أو البريد الإلكتروني:
            <input type="text" name="username" required>
        </label>
        <label>كلمة المرور:
            <input type="password" name="password" required>
        </label>
        <button type="submit">دخول</button>
    </form>
</div>
</body>
</html>
