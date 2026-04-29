<?php
session_start();

// Include DB connection
include("../config-php-files/db_connection.php");

// Check DB connection
if (!isset($con)) {
    die("Database connection not established.");
}

// Fetch all delivery statuses
$sql = "SELECT * FROM delivery_status";
$result = mysqli_query($con, $sql);

?>

<!DOCTYPE html>
<html>
<head>
    <title>Order Tracking Overview</title>
    <style>
        table {
            width: 90%;
            margin: 40px auto;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px 15px;
            border: 1px solid #aaa;
            text-align: left;
        }
        th {
            background-color: #f4f4f4;
        }
        a.button {
            padding: 6px 12px;
            background-color: #007BFF;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
    </style>
</head>
<body>

<h2 style="text-align:center;">All Orders - Tracking Status</h2>

<table>
    <tr>
        <th>Order ID</th>
        <th>Product ID</th>
        <th>Driver ID</th>
        <th>Status</th>
        <th>Action</th>
    </tr>

    <?php if (mysqli_num_rows($result) > 0): ?>
        <?php while ($row = mysqli_fetch_assoc($result)): ?>
            <tr>
                <td><?php echo htmlspecialchars($row['order_id']); ?></td>
                <td><?php echo htmlspecialchars($row['product_id']); ?></td>
                <td><?php echo htmlspecialchars($row['driver_id']); ?></td>
                <td><?php echo htmlspecialchars(ucwords(str_replace('_', ' ', $row['status']))); ?></td>
                <td><a class="button" href="track_map.php?order_id=<?php echo $row['order_id']; ?>">View</a></td>
            </tr>
        <?php endwhile; ?>
    <?php else: ?>
        <tr>
            <td colspan="5">No orders found.</td>
        </tr>
    <?php endif; ?>
</table>

</body>
</html>
