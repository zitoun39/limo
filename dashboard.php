<?php
// dashboard.php
session_start();
if (!isset($_SESSION['user_id'])) {
    header('Location: index.php');
    exit;
}
require_once __DIR__ . '/includes/db_connection.php';
include __DIR__ . '/includes/header.php';
?>
<h1>مرحبا، <?= htmlspecialchars($_SESSION['user_name']) ?></h1>
<ul>
    <li><a href="pages/sample_form.php">تسجيل عينة</a></li>
    <li><a href="pages/sample_list.php">قائمة العينات</a></li>
    <li><a href="pages/result_entry.php">إدخال نتائج</a></li>
    <li><a href="pages/standards.php">إعداد المعايير</a></li>
    <li><a href="pages/users.php">إدارة المستخدمين</a></li>
</ul>
<?php include __DIR__ . '/includes/footer.php'; ?>
