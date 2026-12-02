<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: ../login.php");
    exit();
}

include "../config/db.php";

if (isset($_POST['delete'])) {
    $id = (int) $_POST['id'];
    $conn->begin_transaction();

    try {

        $sql = "DELETE FROM book_author WHERE Book_ID = $id";
        $conn->query(query: $sql);

        $sql = "DELETE FROM books WHERE Book_ID = $id";
        $conn->query(query: $sql);

        $conn->commit();

        header("Location: index.php");
        exit();

    } catch (mysqli_sql_exception $e) {

        $conn->rollback();

        echo "<script>
            alert('Cannot delete this book because it has related records.');
            window.location.href = 'index.php';
        </script>";
    }
}
?>