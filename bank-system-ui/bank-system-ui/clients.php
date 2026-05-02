<?php include 'config.php'; ?>
<!DOCTYPE html>
<html>
<head>
  <title>Clients</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>

<nav>
  
  <a href="accounts.php">Accounts</a>
  <a href="operations.php">Operations</a>
  <a href="transfers.php">Transfers</a>
</nav>

<div class="container box">
  <h2>Clients List</h2>

  <table width="100%" border="1" cellpadding="10">
    <tr>
      <th>Client ID</th>
      <th>Name</th>
      <th>Phone</th>
      <th>Number of Accounts</th>
      <th>Total Balance</th>
    </tr>

    <?php
    // Call GetClientAccountCount function for each client
    $stmt = $conn->query("
        SELECT clientID, cname, numTel, 
              GetClientAccountCount(clientID) AS numAccounts,
              GetTotalBalance(clientID) AS totalBalance  -- NEW
        FROM Clients
    ");
    while($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        echo "<tr>
                <td>{$row['clientID']}</td>
                <td>{$row['cname']}</td>
                <td>{$row['numTel']}</td>
                <td>{$row['numAccounts']}</td>
                <td>{$row['totalBalance']}</td>
              </tr>";
    }
    ?>
  </table>
</div>

</body>
</html>
