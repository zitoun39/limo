<?php
// requests/add_sample.php
header("Content-Type: application/json; charset=utf-8");
session_start();
if (!isset($_SESSION['user_id'])) {
    http_response_code(401);
    echo json_encode(["success" => false, "message" => "غير مصرح"]);
    exit;
}
require_once __DIR__ . '/../includes/db_connection.php';
$date = $_POST['collection_date'] ?? '';
$type = $_POST['sample_type'] ?? '';
$location = $_POST['location'] ?? '';
if (!$date || !$type || !$location) {
    http_response_code(400);
    echo json_encode(["success" => false, "message" => "Missing field"]);
    exit;
}
$stmt = $pdo->prepare("INSERT INTO samples (collection_date, sample_type, location, created_by) VALUES (?, ?, ?, ?)");
$stmt->execute([$date, $type, $location, $_SESSION['user_id']]);
echo json_encode(["success" => true, "message" => "تم حفظ العينة"]);
?>