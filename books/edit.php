<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: ../login.php");
    exit();
}

include "../config/db.php";
if (!isset($_GET['id'])) {
    header("Location: index.php");
    exit();
}

$id = (int) $_GET['id'];

$sql = "SELECT * FROM books WHERE Book_ID = $id";

$result = $conn->query(query: $sql);

if ($result->num_rows == 1) {
    $row = $result->fetch_assoc();
} else {
    header("Location: index.php");
    exit();
}

if (isset($_POST['edit'])) {

    $title = $conn->real_escape_string($_POST['title']);
    $isbn = $conn->real_escape_string($_POST['isbn']);
    $year = (int) $_POST['year'];
    $catagory = $conn->real_escape_string($_POST['catagory']);
    $edition = $conn->real_escape_string($_POST['edition']);
    $status = $conn->real_escape_string($_POST['status']);
    $publisher = (int) $_POST['publisher'];

    $sql = "UPDATE books SET
        Title = '$title',
        ISBN = '$isbn',
        Publication_Year = $year,
        Catagory = '$catagory',
        Edition = '$edition',
        Availability_Status = '$status',
        Publisher_ID = $publisher
        WHERE Book_ID = $id";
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

        <h1>Edit Book</h1>
        <p class="subtitle">University Library Management System</p>

        <form action="" method="POST">
            <div class="input-field">
                <label for="title">Book Title</label>
                <input type="text" id="title" name="title" value="<?php echo htmlspecialchars($row['Title']); ?>" required>
            </div>

            <div class="input-field">
                <label for="isbn">ISBN</label>
                <input type="text" id="isbn" name="isbn" value="<?php echo htmlspecialchars($row['ISBN']); ?>" required>
            </div>

            <div class="input-field">
                <label for="year">Publication Year</label>
                <input type="number" id="year" name="year" value="<?php echo $row['Publication_Year']; ?>" required>
            </div>

            <div class="input-field">
                <label for="catagory">Category</label>

                <select id="catagory" name="catagory" required>
                <option value="">Select Category</option>

                <?php
                    $categories = [
                        "COMPUTER_SCIENCE",
                        "MATHEMATICS",
                        "HISTORY",
                        "GENERAL_KNOWLEDGE",
                        "LITERATURE",
                        "FICTION",
                        "SCIENCE",
                        "FINANCE",
                        "PSYCHOLOGY",
                        "FANTASY",
                        "POETRY",
                        "PHILOSOPHY",
                        "MYSTERY",
                        "STRATEGY",
                        "HORROR",
                        "SCIENCE_FICTION"
                        ];

                    foreach ($categories as $category) {
                     ?>

                    <option value="<?php echo $category; ?>"
                    <?php if ($row['Catagory'] == $category) echo 'selected'; ?>>

                    <?php echo $category; ?>

                    </option>

                    <?php } ?>

                    </select>
            </div>

            <div class="input-field">
                <label for="edition">Edition</label>
                <input type="text" id="edition" name="edition"  value="<?php echo htmlspecialchars($row['Edition']); ?>" required>
            </div>

            <div class="input-field">
                <label for="status">Availability Status</label>

                <select id="status" name="status" required>

                <?php
                    $statuses = [
                        "Available",
                        "Borrowed",
                        "Reserved",
                        "Damaged",
                        "Unavailable"
                        ];

                    foreach ($statuses as $status) {
                    ?>

                        <option value="<?php echo $status; ?>"
                            <?php if ($row['Availability_Status'] == $status) echo 'selected'; ?>>

                            <?php echo $status; ?>

                        </option>

                    <?php } ?>

                </select>
            </div>

            <div class="input-field">
                <label for="publisher">Publisher ID</label>
                <input type="number" id="publisher" name="publisher" value="<?php echo $row['Publisher_ID']; ?>" required>
            </div>

            <button type="submit" name="edit" class="submit-button">Update Book</button>

        </form>

        <p class="login-link">
            <a href="index.php">Back to Book Management</a>
        </p>

    </div>
</body>
</html>