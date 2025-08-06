<?php
// backend/login.php
header("Content-Type: application/json; charset=utf-8");
session_start();

// الاتصال بقاعدة البيانات
require_once __DIR__ . "/config.php";

// 1) قراءة JSON المرسال في جسم الطلب
$raw = file_get_contents("php://input");
$data = json_decode($raw, true);

// 2) استخراج الحقول الصحيحة
$email    = trim($data["username"] ?? "");
$password = $data["password"] ?? "";

// 3) التحقق من القيم
if ($email === "" || $password === "") {
    http_response_code(400);
    echo json_encode([
        "success" => false,
        "message" => "الرجاء تعبئة اسم المستخدم وكلمة المرور"
    ]);
    exit;
}

try {
    // 4) جلب المستخدم من قاعدة البيانات
    $stmt = $pdo->prepare("
        SELECT id, name, email, password_hash, role 
        FROM users 
        WHERE email = :email OR name = :email
        LIMIT 1
    ");
    $stmt->execute([":email" => $email]);
    $user = $stmt->fetch();

    // 5) التحقق من وجوده ومطابقة كلمة المرور
    if ($user && password_verify($password, $user["password_hash"])) {
        // حفظ الجلسة
        $_SESSION["user_id"]   = $user["id"];
        $_SESSION["user_name"] = $user["name"];
        $_SESSION["user_role"] = $user["role"];

        // 6) إعادة استجابة JSON ناجحة
        echo json_encode([
            "success" => true,
            "message" => "تم تسجيل الدخول بنجاح",
            "user"    => [
                "id"       => $user["id"],
                "username" => $user["name"],
                "email"    => $user["email"],
                "role"     => $user["role"]
            ]
        ]);
        exit;
    } else {
        // اسم مستخدم أو كلمة مرور خاطئة
        http_response_code(401);
        echo json_encode([
            "success" => false,
            "message" => "اسم المستخدم أو كلمة المرور غير صحيحة"
        ]);
        exit;
    }

} catch (PDOException $e) {
    // خطأ داخلي في الخادم
    http_response_code(500);
    echo json_encode([
        "success" => false,
        "message" => "حدث خطأ داخلي، حاول لاحقًا"
    ]);
    exit;
}
?>