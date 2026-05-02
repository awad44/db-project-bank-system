<?php include 'config.php'; ?>
<!DOCTYPE html>
<html>
<head>
    <title>Bank System</title>
    <link rel="stylesheet" href="style2.css">
</head>
<body>

<div class="container">

    <h1 style="text-align:center;">Bank System Dashboard</h1>

    <div class="cards">

        <a href="clients.php" class="card">
            <h2>Clients</h2>
            <p>Manage clients and view details</p>
        </a>

        <a href="accounts.php" class="card">
            <h2>Accounts</h2>
            <p>View and manage bank accounts</p>
        </a>

        <a href="operations.php" class="card">
            <h2>Operations</h2>
            <p>Deposits and withdrawals</p>
        </a>

        <a href="transfers.php" class="card">
            <h2>Transfers</h2>
            <p>Account to account transfers</p>
        </a>

        <a href="show_accounts_transfers.php" class="card">
            <h2>Accounts & Transfers</h2>
            <p>View accounts with related transfers</p>
        </a>

    </div>

</div>

</body>
</html>