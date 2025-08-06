<?php
session_start();
require_once __DIR__ . '/db_connection.php';
if (!isset($_SESSION['user_id'])) {
    header('Location: index.php');
    exit;
}
?>
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <title>نظام LIMS</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<nav>
    <ul>
        <li><a href="dashboard.php">لوحة التحكم</a></li>
        <li><a href="index.php">تسجيل الخروج</a></li>
    </ul>
</nav>
<main>
