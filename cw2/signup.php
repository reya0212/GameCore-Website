<?php
$msg = $error = "";
$fullname = $Username = $Email = "";

// On form submit
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $fullname = trim($_POST['fullname']);
    $Username = trim($_POST['Username']);
    $Email = trim($_POST['Email']);
    $Password = $_POST['Password'];
    $confirm = $_POST['confirm_Password'];

    // Check if Passwords match
    if ($Password !== $confirm) {
        $error = "Passwords do not match.";
    } else {
        // Password pattern: 1 letter, 1 number, 1 special character, min 6 characters
        $pattern = "/^(?=.*[A-Za-z])(?=.*\d)(?=.*[^A-Za-z0-9]).{6,}$/";
        if (!preg_match($pattern, $Password)) {
            $error = "Password must include at least one letter, one number, and one special character.";
        } else {
            // Connect to the database
            $conn = new mysqli("localhost", "root", "reya0228", "gaming_site");
            if ($conn->connect_error) {
                die("Connection failed: " . $conn->connect_error);
            }

            // Check if Username is taken
            $stmt = $conn->prepare("SELECT User_ID FROM Users WHERE Username = ?");
            $stmt->bind_param("s", $Username);
            $stmt->execute();
            $stmt->store_result();

            if ($stmt->num_rows > 0) {
                $error = "Username already taken.";
            } else {
                // Generate User_ID manually (example: USER001, USER002, etc.)
                $User_ID = 'U' . str_pad(rand(1, 9999), 3, '0', STR_PAD_LEFT);  // Example: USER001, USER002, etc.

                // Hash the password before storing
                $hashedPassword = password_hash($Password, PASSWORD_DEFAULT);

                // Store user in the database
                $insert = $conn->prepare("INSERT INTO Users (User_ID, fullname, Username, Email, Password, DateJoined) VALUES (?, ?, ?, ?, ?, NOW())");
                $insert->bind_param("sssss", $User_ID, $fullname, $Username, $Email, $hashedPassword);

                if ($insert->execute()) {
                    $msg = "Account created successfully! You can now log in.";
                    $fullname = $Username = $Email = "";
                } else {
                    $error = "Error creating account.";
                }

                $insert->close();
            }

            $stmt->close();
            $conn->close();
        }
    }
}


?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>GameCore Signup</title>
    <link rel="stylesheet" href="css/mycss.css">
<style>
  body {
    background-image: url('images/signlog.gif');
    background-size: cover; /* Makes sure the image covers the entire body */
    background-position: center; /* Centers the background image */
    background-repeat: no-repeat; /* Ensures the image doesn’t repeat */
    margin: 0;
  }

  .signup-container {
    max-width: 400px;
    margin: 60px auto; /* Centers the container horizontally */
    background-color: rgba(1, 50, 67, 0.9); /* Semi-transparent background */
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 0 12px rgba(0, 0, 0, 0.5);
    text-align: center;
  }

  .signup-title {
    color: #93E9BE;
    margin-bottom: 20px;
    font-size: 28px;
  }

  form input[type="text"],
  form input[type="email"],
  form input[type="password"] {
    width: calc(100% - 28px); /* Ensures the input fields fit the container with padding */
    padding: 12px 14px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 8px;
    background-color: #f9f9f9;
    color: #000;
    font-size: 16px;
    box-sizing: border-box; /* Includes padding and border in width */
  }

  form button {
    width: 100%;
    padding: 14px;
    background-color: #39c379;
    border: none;
    border-radius: 8px;
    font-size: 18px;
    color: #fff;
    cursor: pointer;
    margin-top: 12px;
    transition: background-color 0.3s ease-in-out;
  }

  form button:hover {
    background-color: #2ea562;
  }

  .note {
    font-size: 14px;
    color: #cccccc;
    margin-top: 12px;
  }

  .note a {
    color: #93E9BE;
    text-decoration: underline;
  }

  .success {
    color: #4caf50;
    text-align: center;
    margin-bottom: 12px;
  }

  .error {
    color: #f44336;
    text-align: center;
    margin-bottom: 12px;

 
</style>



</head>
<body>
<?php session_start(); // Start the session ?>

<div class="header">
    <div class="logo">
        <a href="home.php"><img src="images/logo.png" alt="GameCore Logo" style="height: 80px;"></a>
    </div>
    <div class="auth">
        <?php if (isset($_SESSION['Username'])): ?>
            <!-- If the user is logged in, show their username and a logout link -->
            <span>Welcome, <?php echo htmlspecialchars($_SESSION['Username']); ?></span> | 
            <a href="logout.php"><span>Logout</span></a>
        <?php else: ?>
            <!-- If the user is not logged in, show Login and Sign Up links -->
            <a href="login.php" class="currentpage"><span>Login</span></a> | 
            <a href="signup.php"><span>Sign Up</span></a>
        <?php endif; ?>
    </div>
</div>

  <div class="menu">
    
    <a href="home.php">Home</a>
    <a href="about.html">About</a>
    <a href="explore.php">Explore</a>
    <a href="games2.php">Games</a>
    <a href="community.php">Reviews</a>
  </div>

    </div>

<div class="signup-container">
    <h2 class="signup-title">Join GameCore!</h2>
    <?php if ($msg) echo "<p class='success'>$msg</p>"; ?>
    <?php if ($error) echo "<p class='error'>$error</p>"; ?>
    <form method="post" action="">
        <input type="text" name="fullname" placeholder="Full Name" value="<?php echo $fullname; ?>" required>
        <input type="text" name="Username" placeholder="Username" value="<?php echo $Username; ?>" required>
        <input type="Email" name="Email" placeholder="Email" value="<?php echo $Email; ?>" required>

        <div class="Password-field">
            <input type="Password" id="Password" name="Password" placeholder="Password" required>
        </div>

        <div class="Password-field">
            <input type="Password" id="confirm_Password" name="confirm_Password" placeholder="Confirm Password" required>
        </div>

        <button type="submit">Sign Up</button>
    </form>
    <p class="note">Password must contain letters, at least one number, and one special character.</p>
    <p class="note">Already have an account? <a href="login.php">Login here</a>.</p>
<form method="POST" action="signup.php" onsubmit="return validateForm()">
    <!-- your other inputs -->

    <label style="display: flex; align-items: center; gap: 8px; margin-top: 15px;">
        <input type="checkbox" id="terms" name="terms">
        <span>I agree to the <a href="about.php" target="_blank" style="color: #48a775;">Terms and Conditions</a></span>
    </label>
	
</form>



</div>
</div>
 <div class= 'footer'>
    <p>&copy; 2025 GameCore. All rights reserved.</p>
  </div>
</body>
</html>
