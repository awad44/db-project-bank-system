<?php include 'config.php'; ?>
<!DOCTYPE html>
<html>
<head>
  <title>Transfers</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>

<nav>
  
  <a href="clients.php">Clients</a>
  <a href="accounts.php">Accounts</a>
  <a href="operations.php">Operations</a>
  
</nav>

<div class="container box">
    <h2>All Transfers</h2>

    <table width="100%" border="1" cellpadding="10">
        <tr>
            <th>Transfer ID</th>
            <th>From Account</th>
            <th>To Account</th>
            <th>From Operation ID</th>
            <th>To Operation ID</th>
            <th>Amount</th>
            <th>Date</th>
        </tr>

        <?php
        $stmt = $conn->query("SELECT * FROM Transfers ORDER BY dateTr DESC");
        while($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            echo "<tr>
                <td>{$row['transferId']}</td>
                <td>{$row['fromAccId']}</td>
                <td>{$row['toAccId']}</td>
                <td>{$row['fromOpId']}</td>
                <td>{$row['toOpId']}</td>
                <td>{$row['amount']}</td>
                <td>{$row['dateTr']}</td>
            </tr>";
        }
        ?>
    </table>
</div>

</body>
</html>