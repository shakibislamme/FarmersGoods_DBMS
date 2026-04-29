
<?php
session_start();
include("../config-php-files/db_connection.php");

if (!isset($con)) {
    die("Database connection not established.");
}

// Fetch order tracking data
$sql = "SELECT 
            o.Order_ID,
            o.Product_ID,
            CASE 
                     WHEN o.Order_Status IS NOT NULL THEN o.Order_Status
                     WHEN p.Order_ID IS NOT NULL THEN 'packaged'
                     ELSE 'ordered'
                 END AS status,
            COALESCE(p.Packaging_Date, o.Order_Date) AS updated_at
        FROM ordertable o
        LEFT JOIN package p ON o.Order_ID = p.Order_ID
        
        ORDER BY o.Order_ID ASC";

$result = mysqli_query($con, $sql);
$orders = [];

if ($result && mysqli_num_rows($result) > 0) {
    while ($row = mysqli_fetch_assoc($result)) {
        $orders[] = $row;
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Track Orders</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        .order-tracking {
            width: 90%;
            max-width: 900px;
            margin: 30px auto;
            background: #fff;
            padding: 20px 30px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }
        .order-id {
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 15px;
        }
        .status-flow {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .step {
            text-align: center;
            flex: 1;
            position: relative;
        }
        .step:not(:last-child)::after {
            content: '';
            position: absolute;
            right: -50%;
            top: 20px;
            width: 100%;
            height: 4px;
            background: #ccc;
            z-index: 0;
        }
        .circle {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: #ccc;
            margin: 0 auto;
            z-index: 1;
            position: relative;
        }
        .circle.active {
            background: #28a745;
        }
        .label {
            margin-top: 8px;
            font-size: 14px;
        }
        .green { color: #28a745; }
    </style>
</head>
<body>
    <h2 style="text-align:center;">Live Order Tracking Status</h2>

    <?php if (!empty($orders)): ?>
        <?php foreach ($orders as $order): ?>
            <?php 
                $status = strtolower($order['status']);
                $steps = ['ordered', 'packaged', 'in transit', 'delivered'];
                $currentStep = array_search($status, $steps);
                if ($currentStep === false) $currentStep = 0;
            ?>
            <div class="order-tracking">
                <div class="order-id">Order #<?php echo htmlspecialchars($order['Order_ID']); ?></div>
                <div class="status-flow">
                    <?php foreach ($steps as $index => $step): ?>
                        <div class="step">
                            <div class="circle <?php echo ($index <= $currentStep) ? 'active' : ''; ?>"></div>
                            <div class="label <?php echo ($index <= $currentStep) ? 'green' : ''; ?>">
                                <?php echo ucfirst($step); ?>
                            </div>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
        <?php endforeach; ?>
    <?php else: ?>
        <p style="text-align:center;">No order data found.</p>
    <?php endif; ?>

    <div style='text-align:center; margin-top: 30px;'>
        <button onclick='history.back()' style='padding:10px 20px; font-size:16px; cursor:pointer; background-color:#007bff; color:white; border:none; border-radius:5px;'>Go Back</button>
    </div>
</body>

</html>
