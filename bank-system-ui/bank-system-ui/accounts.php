<?php include 'config.php'; ?>
<!DOCTYPE html>
<html>
<head>
  <title>Accounts</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>

<nav>
  
  <a href="clients.php">Clients</a>
  
  <a href="operations.php">Operations</a>
  <a href="transfers.php">Transfers</a>
</nav>

<div class="container box">
  <h2>Accounts List</h2>

  <table width="100%" border="1" cellpadding="10">
      <tr>
          <th>Account ID</th>
          <th>Client ID</th>
          <th>Balance</th>
          <th>Branch</th>
          <th>Date Created</th>
          <th>Number of Operations</th>
      </tr>

      <?php
      // Only select accounts that still exist
      $stmt = $conn->query("
          SELECT a.accId, ca.clientId, a.balance, ca.branch, a.dateCreation, a.nbrBOp
          FROM Accounts a
          JOIN ClientAccounts ca ON a.accId = ca.accId
          ORDER BY a.dateCreation DESC
      ");

      while($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
          echo "<tr>
              <td>{$row['accId']}</td>
              <td>{$row['clientId']}</td>
              <td>{$row['balance']}</td>
              <td>{$row['branch']}</td>
              <td>{$row['dateCreation']}</td>
              <td>{$row['nbrBOp']}</td>
          </tr>";
      }
      ?>
  </table>
</div>

</body>
</html>
