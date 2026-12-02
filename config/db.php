<?php
$servername = "localhost";

$username = "root";

$password = "";

$dbname = "university_library";

$port = 3306;

$conn = new mysqli(hostname: $servername, username: $username, password: $password, database: $dbname, port: $port);

if($conn -> connect_error){
    die("Connection failed: " . $conn->connect_error);
} else {
    echo "<script>console.log('Database connected successfully');</script>";
}