<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: ../login.php");
    exit();
}
include "../config/db.php";

if (isset($_POST['add'])) {

    $title = $_POST['title'];
    $isbn = $_POST['isbn'];
    $year = $_POST['year'];
    $catagory = $_POST['catagory'];
    $edition = $_POST['edition'];
    $status = $_POST['status'];
    $publisher = $_POST['publisher'];

    $sql = "INSERT INTO books
            (Title, ISBN, Publication_Year, Catagory, Edition, Availability_Status, Publisher_ID)
            VALUES ('$title', '$isbn', $year, '$catagory', '$edition', '$status', $publisher)";
    $result = $conn->query(query: $sql);

    if ($result == TRUE) {
        header("Location: index.php");
        exit();
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>University Library Management</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <div class="card add-book-card">

        <h1>Add New Book</h1>
        <p class="subtitle">University Library Management System</p>

        <form action="" method="POST">
            <div class="input-field">
                <label for="title">Book Title</label>
                <input type="text" id="title" name="title" placeholder="Enter Book Title" required>
            </div>

            <div class="input-field">
                <label for="isbn">ISBN</label>
                <input type="text" id="isbn" name="isbn" placeholder="Enter ISBN" required>
            </div>

            <div class="input-field">
                <label for="year">Publication Year</label>
                <input type="number" id="year" name="year" placeholder="Enter Publication Year" required>
            </div>

            <div class="input-field">
                <label for="catagory">Category</label>
                <select id="catagory" name="catagory" required>
                    <option value="">Select Category</option>
                    <option value="COMPUTER_SCIENCE">Computer Science</option>
                    <option value="MATHEMATICS">Mathematics</option>
                    <option value="HISTORY">History</option>
                    <option value="GENERAL_KNOWLEDGE">General Knowledge</option>
                    <option value="LITERATURE">Literature</option>
                    <option value="FICTION">Fiction</option>
                    <option value="SCIENCE">Science</option>
                    <option value="FINANCE">Finance</option>
                    <option value="PSYCHOLOGY">Psychology</option>
                    <option value="FANTASY">Fantasy</option>
                    <option value="POETRY">Poetry</option>
                    <option value="PHILOSOPHY">Philosophy</option>
                    <option value="MYSTERY">Mystery</option>
                    <option value="STRATEGY">Strategy</option>
                    <option value="HORROR">Horror</option>
                    <option value="SCIENCE_FICTION">Science Fiction</option>
                </select>
            </div>

            <div class="input-field">
                <label for="edition">Edition</label>
                <input type="text" id="edition" name="edition" placeholder="Enter Edition" required>
            </div>

            <div class="input-field">
                <label for="status">Availability Status</label>
                <select id="status" name="status" required>
                    <option value="Available">Available</option>
                    <option value="Borrowed">Borrowed</option>
                    <option value="Reserved">Reserved</option>
                    <option value="Damaged">Damaged</option>
                    <option value="Unavailable">Unavailable</option>
                </select>
            </div>

            <div class="input-field">
                <label for="publisher">Publisher ID</label>
                <input type="number" id="publisher" name="publisher" placeholder="Enter Publisher ID" required>
            </div>

            <button type="submit" name="add" class="submit-button">Add Book</button>

        </form>

        <p class="login-link">
            <a href="index.php">Back to Book Management</a>
        </p>

    </div>
</body>
</html>