<?php
// requests/login.php
header("Content-Type: application/json; charset=utf-8");
session_start();
require_once __DIR__ . '/../includes/db_connection.php';
$raw = file_get_contents("php://input");
$data = json_decode($raw, true);
$email = trim($data["username"] ?? "");
$password = $data["password"] ?? "";
if ($email === "" || $password === "") {
    http_response_code(400);
    echo json_encode(["success" => false, "message" => "الرجاء تعبئة الحقول"]);
    exit;
}
$stmt = $pdo->prepare("SELECT id, name, email, password_hash, role FROM users WHERE email = :email OR name = :email LIMIT 1");
$stmt->execute([":email" => $email]);
$user = $stmt->fetch();
if ($user && password_verify($password, $user["password_hash"])) {
    $_SESSION["user_id"] = $user["id"];
    $_SESSION["user_name"] = $user["name"];
    echo json_encode(["success" => true, "message" => "تم تسجيل الدخول", "user" => $user]);
    exit;
} else {
    http_response_code(401);
    echo json_encode(["success" => false, "message" => "بيانات الاعتماد خاطئة"]);
    exit;
}
?>