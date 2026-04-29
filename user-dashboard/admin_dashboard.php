
<?php
session_start();
ini_set('display_errors', 1);
error_reporting(E_ALL);

// FINAL VERSION: Only allow access if admin
if (!isset($_SESSION['user_type']) || $_SESSION['user_type'] !== 'admin') {
    header("Location: ../signIn.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Agricultural Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        .dashboard-header {
            background-color: #343a40;
            color: white;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .logout-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 4px;
            text-decoration: none;
        }
        .logout-btn:hover {
            background-color: #c82333;
        }
        .tile {
            padding: 2rem;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            text-align: center;
            transition: transform 0.2s ease;
        }
        .tile:hover {
            transform: scale(1.03);
        }
        .tile a {
            text-decoration: none;
            color: #343a40;
            font-weight: 600;
        }
        main {
            flex: 1;
        }
        footer {
            background-color: #343a40;
            color: white;
            text-align: center;
            padding: 1rem;
        }
    </style>
</head>
<body>
    <header class="dashboard-header">
        <h2>Welcome, Admin 👋</h2>
        <a href="../signIn.php" class="logout-btn">Sign Out</a>
    </header>
    <main class="container my-5">
        <div class="row g-4">
        <div class="col-md-3"><div class="tile"><a href="admin_products.php">Products</a></div></div>
            <div class="col-md-3"><div class="tile"><a href="users.php">Users</a></div></div>
            <div class="col-md-3"><div class="tile"><a href="orders.php">Orders</a></div></div>
            <div class="col-md-3"><div class="tile"><a href="inspection.php">Inspection</a></div></div>
            <div class="col-md-3"><div class="tile"><a href="packaging.php">Packaging</a></div></div>
            <div class="col-md-3"><div class="tile"><a href="track_map.php">Track Products</a></div></div>
            <div class="col-md-3"><div class="tile"><a href="reports.php">Reports & Graphs</a></div></div>
            <div class="col-md-3"><div class="tile"><a href="warehouse.php">Warehouse</a></div></div>
        </div>
    </main>
    <footer>
        &copy; <?php echo date('Y'); ?> Agricultural Management System. All rights reserved.
    </footer>
</body>
</html>
