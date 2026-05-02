<?php include 'config.php'; ?>
<!DOCTYPE html>
<html>
<head>
  <title>Bank Operations</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>

<nav>
  
  <a href="clients.php">Clients</a>
  <a href="accounts.php">Accounts</a>
  
  <a href="transfers.php">Transfers</a>
</nav>

<div class="container box">
  <h2>Operations List</h2>

  <table width="100%" border="1" cellpadding="10">
    <tr>
      <th>Op ID</th>
      <th>Account</th>
      <th>Client</th>
      <th>Amount</th>
      <th>Type</th>
      <th>Date</th>
    </tr>

    <?php
    // Only select operations for accounts that still exist
    $stmt = $conn->query("
        SELECT b.opId, b.accId, b.clientId, b.amount, b.typeOp, b.dateOp
        FROM BankOperations b
        JOIN Accounts a ON b.accId = a.accId
        ORDER BY b.dateOp DESC
    ");

    while($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        echo "<tr>
                <td>{$row['opId']}</td>
                <td>{$row['accId']}</td>
                <td>{$row['clientId']}</td>
                <td>{$row['amount']}</td>
                <td>{$row['typeOp']}</td>
                <td>{$row['dateOp']}</td>
              </tr>";
    }
    ?>
  </table>
</div>

</body>
</html>
