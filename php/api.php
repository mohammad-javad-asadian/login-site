<?php

// 1. اجازه دادن به هر منبعی برای دسترسی (برای محیط توسعه)
header("Access-Control-Allow-Origin: *");

// 2. اجازه دادن به متدهای مورد نیاز
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");

// 3. اجازه دادن به هدرهایی که مرورگر ممکن است بفرستد
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

// 4. پاسخ به درخواست Preflight مرورگر (بسیار مهم برای متدهای POST/PUT/DELETE)
if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    // اگر درخواست از نوع OPTIONS بود، فقط هدرها را بفرست و استاپ کن
    http_response_code(200);
    exit();
}

// حالا بقیه کدهای قبلی تو...
include_once './Database.php';
include_once './User.php';
// ... بقیه کدها

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: POST, GET, PUT, DELETE");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

include_once 'Database.php';
include_once 'User.php';

$database = new Database();
$db = $database->getConnection();
$user = new User($db);

$method = $_SERVER['REQUEST_METHOD'];
$data = json_decode(file_get_contents("php://input"));

switch($method) {
    case 'GET':
        if (isset($data->id)) {
            // دریافت یک کاربر خاص
            $user->id = $data->id;
            $result = $user->readOne();
            echo json_encode($result ? $result : ["message" => "User not found"]);
        } else {
            // دریافت همه کاربران
            $stmt = $user->readAll();
            $users = $stmt->fetchAll(PDO::FETCH_ASSOC);
            echo json_encode($users);
        }
        break;

    case 'POST':
        if(!empty($data->username) && !empty($data->email)) {
            $user->username = $data->username;
            $user->password = $data->password;
            $user->email = $data->email;
            $user->address = $data->address ?? null;
            $user->age = $data->age ?? null;
            $user->phone = $data->phone ?? null;

            if($user->create()) {
                echo json_encode(["message" => "User created successfully."]);
            } else {
                echo json_encode(["message" => "Unable to create user."]);
            }
        } else {
            echo json_encode(["message" => "Incomplete data."]);
        }
        break;

    case 'PUT':
        if(!empty($data->id)) {
            $user->id = $data->id;
            $user->username = $data->username;
            $user->email = $data->email;
            $user->address = $data->address;
            $user->age = $data->age;
            $user->phone = $data->phone;

            if($user->update()) {
                echo json_encode(["message" => "User updated."]);
            } else {
                echo json_encode(["message" => "Update failed."]);
            }
        }
        break;

    case 'DELETE':
        if(!empty($data->id)) {
            $user->id = $data->id;
            if($user->delete()) {
                echo json_encode(["message" => "User deleted."]);
            } else {
                echo json_encode(["message" => "Delete failed."]);
            }
        }
        break;

    default:
        header("HTTP/1.1 405 Method Not Allowed");
        echo json_encode(["message" => "Method not allowed."]);
        break;
}
?>
