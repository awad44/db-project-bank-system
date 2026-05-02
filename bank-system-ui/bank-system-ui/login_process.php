<?php
session_start();
require 'config.php';

$username = $_POST['username'];
$password = $_POST['password'];

try {
    // Try to connect using user credentials
    $pdo = getConnection($username, $password);

    // Determine role
    if ($username === 'root') {
        $_SESSION['role'] = 'admin';
        header("Location: index.php");
        exit();

    } elseif ($username === 'auditUser') {  
        $_SESSION['role'] = 'audit';
        header("Location: audit_dashboard.php");
        exit();

    } elseif ($username === 'insertUser') {
        $_SESSION['role'] = 'insert';
        header("Location: insert_dashboard.php");
        exit();

    } else {
        die("Unknown user or insufficient privileges.");
    }

} catch (PDOException $e) {
    die("Login failed: " . $e->getMessage());
}
?>
