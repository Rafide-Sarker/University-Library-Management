<?php
session_start();
if(!isset($_SESSION['user_id'])){
    header("Location: ../login.php");
    exit();
}
include "../config/db.php";

$sql = "SELECT * FROM books";
$result = $conn->query(query: $sql);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>University Library Management System</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="book-page">
    <div class="book-container">
        <div class="book-header">
            <h1>Book Management</h1>
            <a href="add.php" class="add-book-button">+ Add Book</a>
            <a href="../logout.php" class="logout-button">Logout</a>
        </div>
        <table class="books-table">
            <thead>
                <tr>
                <th>Book ID</th>
                <th>Book Title</th>
                <th>ISBN</th>
                <th>Publication Year</th>
                <th>Catagory</th>
                <th>Edition</th>
                <th>Availabilty Status</th>
                <th>Publisher ID</th>
                <th>Actions</th>
            </tr>
            </thead>

            <tbody>
                <?php while ($row = $result->fetch_assoc()) { ?>

                    <tr>
                        <td><?php echo $row['Book_ID']; ?></td>
                        <td><?php echo htmlspecialchars($row['Title']); ?></td>
                        <td><?php echo htmlspecialchars($row['ISBN']); ?></td>
                        <td><?php echo $row['Publication_Year']; ?></td>
                        <td><?php echo htmlspecialchars($row['Catagory']); ?></td>
                        <td><?php echo htmlspecialchars($row['Edition']); ?></td>
                        <td><?php echo htmlspecialchars($row['Availability_Status']); ?></td>
                        <td><?php echo $row['Publisher_ID']; ?></td>
                        <td>
                            <div class="action-buttons">
                                <a href="edit.php?id=<?php echo $row['Book_ID']; ?>"
                                    class="edit-button">Edit</a>

                                <form action="delete.php" method="POST" class="delete-form">
                                    <input type="hidden" name="id" value="<?php echo $row['Book_ID']; ?>">
                                    <button type="submit" name="delete" class="delete-button">Delete</button>
                                </form>
                            </div>
                        </td>
                    </tr>

                <?php } ?>
            </tbody>

        </table>
    </div>
</body>
</html>