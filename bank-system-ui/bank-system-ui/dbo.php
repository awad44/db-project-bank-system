<?php
// db.php is included later in login_process.php
?>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Bank System</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="login-container">
    <div class="login-box">
        <h2>Bank System Login</h2>

        <form method="POST" action="login_process.php">
            <input type="text" name="username" placeholder="Username" required>

            <input type="password" name="password" placeholder="Password" required>

            <button type="submit">Login</button>
        </form>
    </div>
</div>

</body>
</html>
