
<?php
session_start();
include("../config-php-files/db_connection.php");

if (!isset($con)) {
    die("Database connection not established.");
}

$delivered = 0;
$total = 0;
$query = "SELECT COUNT(*) as total, 
                 SUM(CASE WHEN Order_Status = 'delivered' THEN 1 ELSE 0 END) as delivered 
          FROM ordertable";
$result = mysqli_query($con, $query);
if ($result) {
    $row = mysqli_fetch_assoc($result);
    $total = $row['total'];
    $delivered = $row['delivered'];
}

$not_delivered = $total - $delivered;
?>

<!DOCTYPE html>
<html>
<head>
    <title>Reports & Graphs (Live Chart)</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        .summary {
            text-align: center;
            font-size: 18px;
            margin-top: 20px;
            color: #555;
        }
        .chart-box {
            max-width: 400px;
            margin: 40px auto;
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        canvas {
            width: 100% !important;
            height: auto !important;
        }
    </style>
</head>
<body>

<h2>📊 Reports & Graphs (Live)</h2>

<div class="summary">
    <p><strong>Total Orders:</strong> <?= $total ?></p>
    <p><strong>Delivered Orders:</strong> <?= $delivered ?></p>
    <p><strong>Not Delivered Orders:</strong> <?= $not_delivered ?></p>
</div>

<div class="chart-box">
    <canvas id="deliveryPieChart"></canvas>
</div>

<script>
    const ctx = document.getElementById('deliveryPieChart').getContext('2d');
    const deliveryPieChart = new Chart(ctx, {
        type: 'pie',
        data: {
            labels: ['Delivered', 'Not Delivered'],
            datasets: [{
                data: [<?= $delivered ?>, <?= $not_delivered ?>],
                backgroundColor: ['#28a745', '#dc3545']
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: {
                    position: 'bottom'
                },
                title: {
                    display: true,
                    text: 'Delivered Orders % (Live)'
                }
            }
        }
    });
</script>

</body>
</html>
