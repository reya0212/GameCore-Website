<?php
session_start(); // Start the session

$msg = $error = "";
$Username = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $Username = trim($_POST['Username']);
    $PasswordInput = $_POST['Password'];

    // Connect to DB
    $conn = new mysqli("localhost", "root", "reya0228", "gaming_site");
    if ($conn->connect_error) {
        die("Connection failed: " . $conn->connect_error);
    }

    // Look for user by Username
    $stmt = $conn->prepare("SELECT User_ID, Password FROM Users WHERE Username = ?");
    $stmt->bind_param("s", $Username);
    $stmt->execute();
    $stmt->store_result();

    // Check if user exists
    if ($stmt->num_rows == 1) {
        $stmt->bind_result($User_ID, $hashedPassword);
        $stmt->fetch();

        // Verify Password
        if (password_verify($PasswordInput, $hashedPassword)) {
            // Set session variables after successful login
            $_SESSION['User_ID'] = $User_ID;
            $_SESSION['Username'] = $Username;

            $msg = "Login successful! Welcome back, $Username.";
            header("Location: home.php"); // Redirect to home page
            exit();
        } else {
            $error = "Invalid username or password.";
        }
    } else {
        $error = "Username not found.";
    }

    $stmt->close();
    $conn->close();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>GameCore Login</title>
    <link rel="stylesheet" href="css/mycss.css">
    <style>
        .signup-container {
            max-width: 400px;
            margin: 80px auto;
            padding: 40px 30px;
            background-color: rgba(0, 43, 54, 0.95);
            border-radius: 12px;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.7);
            color: #ffffff;
            text-align: center;
        }

        .signup-container h2 {
            color: #39c379;
            margin-bottom: 24px;
        }

        form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .signup-container input[type="text"],
        .signup-container input[type="password"] {
            padding: 12px;
            font-size: 15px;
            border: 1px solid #39c379;
            background-color: #001f2d;
            color: #ffffff;
            border-radius: 6px;
            width: 100%;
            box-sizing: border-box;
        }

        .signup-container input:focus {
            outline: none;
            border-color: #93E9BE;
        }

        .submit-btn {
            background-color: #39c379;
            color: #ffffff;
            padding: 12px;
            font-size: 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .submit-btn:hover {
            background-color: #2e9e63;
        }

        .success {
            color: #39c379;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .error {
            color: #ff4d4d;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .note {
            margin-top: 20px;
            font-size: 14px;
            color: #93E9BE;
        }

        .note a {
            color: #39c379;
            text-decoration: none;
        }

        .note a:hover {
            text-decoration: underline;
        }

        .back-btn {
            display: inline-block;
            margin-top: 25px;
            background-color: #002b36;
            color: #93E9BE;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            transition: background-color 0.3s ease;
            font-weight: bold;
        }

        .back-btn:hover {
            background-color: #003847;
            color: #ffffff;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-image: url("images/signlog.gif");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            color: #ffffff;
         
    </style>
</head>
<body>

<div class="header">
    <div class="logo">
        <a href="home.php"><img src="images/logo.png" alt="GameCore Logo" style="height: 80px;"></a>
    </div>
    <div class="auth">
        <?php if (isset($_SESSION['Username'])): ?>
            <span>Welcome, <?php echo $_SESSION['Username']; ?></span> | 
            <a href="logout.php">Logout</a>
        <?php else: ?>
            <a href="login.php" class="currentpage"><span>Login</span></a> | 
            <a href="signup.php"><span>Sign Up</span></a>
        <?php endif; ?>
    </div>
</div>

<div class="menu">
   
    <a href="home.php">Home</a>
    <a href="C:\xampp\htdocs\cw2\aboutus.html">About</a>
    <a href="explore.php">Explore</a>
    <a href="games2.php">Games</a>
    <a href="community.php">Reviews</a>
</div>

<div class="signup-container">
    <h2>Log in to GameCore</h2>

    <?php if ($msg) echo "<p class='success'>$msg</p>"; ?>
    <?php if ($error) echo "<p class='error'>$error</p>"; ?>

    <form method="post" action="">
        <input type="text" name="Username" placeholder="Username" value="<?php echo htmlspecialchars($Username); ?>" required>
        <input type="password" name="Password" placeholder="Password" required>
        <button type="submit" class="submit-btn">Login</button>
    </form>

    <p class="note">Don't have an account? <a href="signup.php">Sign up here</a>.</p>
    <a href="home.php" class="back-btn">Back to Homepage</a>
</div>

<div class= 'footer'>
    <p>&copy; 2025 GameCore. All rights reserved.</p>
  </div>
</body>
</html>
