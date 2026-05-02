

<?php include 'config.php'; ?>
<!DOCTYPE html>
<html>
<head>
    <title>Bank System</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<!-- Navigation Bar -->
<nav>
    <a href="clients.php">Clients</a>
    <a href="accounts.php">Accounts</a>
    <a href="operations.php">Operations</a>
    <a href="transfers.php">Transfers</a>
    
</nav>

<div class="container">

    <!-- Add Client -->
    <div class="box">
        <h2>Add Client</h2>
        <form method="post">
            <input type="text" name="clientID" placeholder="Client ID" required>
            <input type="text" name="clientName" placeholder="Client Name" required>
            <input type="text" name="phone" placeholder="Phone Number" required>
            <button type="submit" name="addClient">Add Client</button>
        </form>
    </div>

    <!-- Delete Client -->
    <div class="box">
        <h2>Delete Client</h2>
        <form method="post">
            <input type="text" name="deleteClientID" placeholder="Client ID" required>
            <button type="submit" name="deleteClient">Delete Client</button>
        </form>
    </div>

    <!-- Add Account -->
    <div class="box">
        <h2>Add Account</h2>
        <form method="POST" action="index.php">
            <input type="text" name="clientId" placeholder="Client ID">
            <input type="text" name="accId" placeholder="Account ID">
            <input type="text" name="balance" placeholder="Balance">
            <input type="text" name="branch" placeholder="Branch">
            <button type="submit" name="addAccount">Add Account</button>
        </form>
    </div>

    <!-- Delete Account -->
   <div class="box">
        <h2>Delete Account</h2>
        <form method="post">
            <input type="text" name="deleteAccID" placeholder="Account ID" required>
            <button type="submit" name="deleteAccount">Delete Account</button>
        </form>
    </div>

    <!-- Add Operation -->
    <div class="box">
        <h2>Add Operation</h2>
        <form method="post">
            <input type="text" name="opAccID" placeholder="Account ID" required>
            <input type="text" name="opClientID" placeholder="Client ID" required>
            <input type="number" name="opAmount" placeholder="Amount" required>
            <select name="opType">
                <option value="D">Deposit</option>
                <option value="W">Withdraw</option>
            </select>
            <button type="submit" name="addOperation">Add Operation</button>
        </form>
    </div>

    <!-- Add Transfer -->
    <div class="container box">
        <h2>Perform Money Transfer</h2>


        <form method="post">
            <input type="text" name="fromAcc" placeholder="From Account ID" required>
            <input type="text" name="toAcc" placeholder="To Account ID" required>
            <input type="number" step="0.01" name="amount" placeholder="Amount" required>
            <button type="submit" name="transferMoney">Transfer</button>
        </form>
    </div>

    <!-- Transfer Client Accounts and Delete Old Client -->
    <div class="box">
        <h2>Transfer Client Accounts</h2>
        <form method="post">
            <input type="text" name="client1" placeholder="Client to delete (Client1)" required>
            <input type="text" name="client2" placeholder="Client to receive accounts (Client2)" required>
            <button type="submit" name="transferClient">Transfer & Delete Client</button>
        </form>
    </div>

</div>

<?php
/* ===== BACKEND CONNECTION ===*/

// ADD CLIENT
if(isset($_POST['addClient'])) {
    $stmt = $conn->prepare("INSERT INTO Clients (clientID, cname, numTel) VALUES (?,?,?)");
    $stmt->execute([
        $_POST['clientID'],
        $_POST['clientName'],
        $_POST['phone']
    ]);
    echo "<script>alert('Client Added Successfully');</script>";
}

// DELETE CLIENT
if(isset($_POST['deleteClient'])) {
    $clientId = $_POST['deleteClientID'];

    try {
        // Call the procedure
        $stmt = $conn->prepare("CALL DeleteClient(?)");
        $stmt->execute([$clientId]);

        // Get the message returned by procedure
        $msg = $stmt->fetch(PDO::FETCH_ASSOC);

        echo "<script>alert('".$msg['Message']."');</script>";

    } catch(PDOException $e) {
        echo "<script>alert('Error: Could not delete client. ".$e->getMessage()."');</script>";
    }
}


// ADD ACCOUNT
if(isset($_POST['addAccount'])) {

    $clientId = $_POST['clientId'];
    $accId = $_POST['accId'];
    $balance = $_POST['balance'];
    $branch = $_POST['branch'];

    try {
        $stmt = $conn->prepare("CALL AddAccountForClient(?, ?, ?, ?)");
        $stmt->execute([$clientId, $accId, $balance, $branch]);

        echo "<script>alert('Account added successfully');</script>";
    } catch(PDOException $e) {
        echo "<script>alert('Error adding account: ".$e->getMessage()."');</script>";
    }
}

// DELETE ACCOUNT
if(isset($_POST['deleteAccount'])) {
    $accId = $_POST['deleteAccID'];

    try {
        // Call the procedure
        $stmt = $conn->prepare("CALL DeleteAccount(?)");
        $stmt->execute([$accId]);

        echo "<script>alert('Account deleted successfully');</script>";
        // Reload the page to reflect changes in all tables
        echo "<script>window.location.href='accounts.php';</script>";
    } catch(PDOException $e) {
        echo "<script>alert('Error deleting account: ".$e->getMessage()."');</script>";
    }
}

// ADD OPERATION – USING BankOperation PROCEDURE
if(isset($_POST['addOperation'])) {
    $stmt = $conn->prepare("CALL BankOperation(?,?,?,?)");
    $stmt->execute([
        $_POST['opAccID'],
        $_POST['opClientID'],
        $_POST['opAmount'],
        $_POST['opType']
    ]);
    $msg = $stmt->fetch();
    echo "<script>alert('Operation Done: {$msg['Message']}');</script>";
}

// ADD TRANSFER – USING PerformMoneyTransfer PROCEDURE
if(isset($_POST['transferMoney'])) {
    $fromAcc = $_POST['fromAcc'];
    $toAcc = $_POST['toAcc'];
    $amount = $_POST['amount'];

    try {
        // Call the stored procedure
        $stmt = $conn->prepare("CALL PerformMoneyTransfer(?, ?, ?)");
        $stmt->execute([$fromAcc, $toAcc, $amount]);

        // Fetch the message returned by the procedure
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        echo "<script>alert('Transfer completed successfully');</script>";
    } catch(PDOException $e) {
        $message = 'Error: ' . $e->getMessage();
    }
}

// TRANSFER CLIENT ACCOUNTS AND DELETE CLIENT1 -using ClientToClient PROCEDURE
if (isset($_POST['transferClient'])) {

    $client1 = $_POST['client1'];
    $client2 = $_POST['client2'];

    try {
        $stmt = $conn->prepare("CALL ClientToClient(?, ?)");
        $stmt->execute([$client1, $client2]);

        echo "<script>alert('Accounts and operations transferred successfully. Client $client1 has been deleted.');</script>";

        $stmt->closeCursor();

    } catch (PDOException $e) {
        echo "<script>alert('Error: ".$e->getMessage()."');</script>";
    }
}
?>



</body>
</html>
