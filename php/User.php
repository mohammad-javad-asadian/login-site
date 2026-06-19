<?php
class User {
    private $conn;
    private $table_name = "users";

    public $id;
    public $username;
    public $password;
    public $email;
    public $address;
    public $age;
    public $phone;

    public function __construct($db) {
        $this->conn = $db;
    }

    // CREATE - ایجاد کاربر جدید
    public function create() {
        $query = "INSERT INTO " . $this->table_name . " 
                  SET username=:username, password=:password, email=:email, address=:address, age=:age, phone=:phone";
        
        $stmt = $this->conn->prepare($query);

        // هش کردن پسورد برای امنیت حداکثری
        $hashed_password = password_hash($this->password, PASSWORD_BCRYPT);

        $stmt->bindParam(":username", $this->username);
        $stmt->bindParam(":password", $hashed_password);
        $stmt->bindParam(":email", $this->email);
        $stmt->bindParam(":address", $this->address);
        $stmt->bindParam(":age", $this->age);
        $stmt->bindParam(":phone", $this->phone);

        return $stmt->execute();
    }

    // READ - خواندن تمام کاربران یا یک کاربر خاص
    public function readAll() {
        $query = "SELECT id, username, email, address,password, age, phone, created_at FROM " . $this->table_name;
        $stmt = $this->conn->prepare($query);
        $stmt->execute();
        return $stmt;
    }

    public function readOne() {
        $query = "SELECT id, username, email, address, age, phone FROM " . $this->table_name . " WHERE id = ? LIMIT 0,1";
        $stmt = $this->conn->prepare($query);
        $stmt->bindParam(1, $this->id);
        $stmt->execute();
        return $stmt->fetch(PDO::FETCH_ASSOC);
    }

    // UPDATE - ویرایش اطلاعات
    public function update() {
        $query = "UPDATE " . $this->table_name . " 
                  SET username=:username, email=:email, address=:address, age=:age, phone=:phone 
                  WHERE id=:id";
        
        $stmt = $this->conn->prepare($query);

        $stmt->bindParam(":username", $this->username);
        $stmt->bindParam(":email", $this->email);
        $stmt->bindParam(":address", $this->address);
        $stmt->bindParam(":age", $this->age);
        $stmt->bindParam(":phone", $this->phone);
        $stmt->bindParam(":id", $this->id);

        return $stmt->execute();
    }

    // DELETE - حذف کاربر
    public function delete() {
        $query = "DELETE FROM " . $this->table_name . " WHERE id = ?";
        $stmt = $this->conn->prepare($query);
        $stmt->bindParam(1, $this->id);
        return $stmt->execute();
    }
}
?>
