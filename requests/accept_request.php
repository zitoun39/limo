<?php
// requests/accept_request.php
header("Content-Type: application/json; charset=utf-8");
session_start();
if (!isset($_SESSION['user_id'])) {
    http_response_code(401);
    echo json_encode(["success" => false, "message" => "غير مصرح"]);
    exit;
}
require_once __DIR__ . '/../includes/db_connection.php';
$id = $_GET['id'] ?? '';
if (!$id) {
    http_response_code(400);
    echo json_encode(["success" => false, "message" => "Missing id"]);
    exit;
}
$stmt = $pdo->prepare("UPDATE requests SET status='accepted' WHERE id = ?");
$stmt->execute([$id]);
echo json_encode(["success" => true, "message" => "تم قبول الطلب"]);
?>