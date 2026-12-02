<?php
session_start();

include "config/db.php";

if (isset($_POST['login'])){
    $email = $conn->real_escape_string($_POST['email']);
    $password = $_POST['password'];
    $sql = "SELECT * FROM users WHERE Email = '$email'";
    
    $result = $conn->query(query: $sql);

    if($result->num_rows==1){
        $user = $result->fetch_assoc();
        if(password_verify($password, $user['Password'])){
            session_regenerate_id(true);
            $_SESSION['user_id'] = $user['User_ID'];
            $_SESSION['username'] = $user['Username'];

    header("Location: books/index.php");
    exit();
        } else{
            echo "<script>alert('Invalid email or password');</script>";
        }
    } else{
        echo "<script>alert('Invalid email or password');</script>";
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <div class="card">
        <h1>Login</h1>
        <p class="subtitle">University Library Management System</p>
        <form action="" method="POST">
            <div class="input-field">
                <label for="email">Email</label>
                <input type="email" id="email" class="email" name="email" placeholder="Enter Your Email" required>
            </div>

            <div class="input-field">
                <label for="password">password</label>
                <input type="password" id="password" class="password" name="password" placeholder="Enter Your Password" required>
            </div>
            <button type="submit" name="login" class="submit-button">Login</button>
        </form>

        <p class="login-link">
            Don't have an account?
            <a href="register.php">Register</a>
        </p>
    </div>
</body>
</html>