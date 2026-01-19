<?php session_start(); 

$servername = "127.0.0.1";
$username = "root";
$password = "reya0228";
$db = "gaming_site";

// Create connection
$conn = new mysqli($servername, $username, $password, $db);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Fetch all reviews with game titles and usernames
$sql = "SELECT r.*, g.Title as GameTitle, g.Image as GameImage, u.Username 
        FROM Reviews r 
        LEFT JOIN Games g ON r.Game_ID = g.Game_ID 
        LEFT JOIN Users u ON r.User_ID = u.User_ID 
        ORDER BY r.ReviewDate DESC";
$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GameCore Community</title>
    <link rel="stylesheet" href="css/mycss.css">
    <style>
        
		.reviews-list {
            padding: 20px;
        }
            .content{background-image: url("images/reviewpage.jpg");}
        .review-card {
            border: 1px solid #ddd;
            margin-bottom: 20px;
            padding: 20px;
            border-radius: 10px;
            background-color: #9ac095;
        }

        .review-game-info {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid #ddd;
        }

        .review-game-info img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
            margin-right: 15px;
        }

        .game-title {
    font-weight: bold;
    font-size: 1.1em;
    margin-bottom: 5px;
    color: #114d2d;
}

.review-content {
    margin-top: 10px;
    color: #114d2d;
}


        .review-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
            font-size: 0.9em;
            color: #666;
        }

        .rating {
            display: inline-block;
            padding: 5px 10px;
            background-color: #007bff;
            color: white;
            border-radius: 15px;
        }

        .username {
            font-weight: bold;
            color: #333;
        }

        .review-date {
            color: #888;
            font-size: 0.9em;
        }

        .no-reviews {
            text-align: center;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 10px;
        }

        .view-game-btn {
            display: inline-block;
            padding: 5px 10px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 0.9em;
            margin-top: 10px;
        }

        .view-game-btn:hover {
            background-color: #218838;
        }
		.content h1 {
    text-align: center;
    font-size: 36px;
    color: #ffff;
    -webkit-text-stroke: 1px #000;
    text-shadow: 2px 2px 6px rgba(0,0,0,0.7);
    margin-bottom: 30px;
}
 footer {
      background-color: #002b36;
      text-align: center;
      padding: 20px;
      font-size: 14px;
      color: #8b949e;
    }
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
            <a href="login.php"><span>Login</span></a> | 
            <a href="signup.php"><span>Sign Up</span></a>
        <?php endif; ?>
    </div>
</div>

<div class="menu">
   
    <a href="home.php">Home</a>
    <a href="about.php">About</a>
    <a href="explore.php">Explore</a>
    <a href="games2.php">Games</a>
    <a href="community.php" class="currentpage">Reviews</a>
</div>



    <div class="content">
        <h1>Community Reviews</h1>

        <div class="reviews-list">
            <?php if ($result->num_rows > 0): ?>
                <?php while ($row = $result->fetch_assoc()): ?>
                    <div class="review-card">
                        <div class="review-game-info">
                            <img src="images/<?php echo htmlspecialchars($row["GameImage"]); ?>" 
                                 alt="<?php echo htmlspecialchars($row["GameTitle"]); ?>">
                            <div>
                                <div class="game-title"><?php echo htmlspecialchars($row["GameTitle"]); ?></div>
                                <a href="gamesdetails2.php?id=<?php echo urlencode($row["Game_ID"]); ?>" 
                                   class="view-game-btn">View Game</a>
                            </div>
                        </div>

                        <div class="review-content">
                            <p><?php echo htmlspecialchars($row["Comment"]); ?></p>
                        </div>

                        <div class="review-meta">
                            <div>
                                <span class="username"><?php echo htmlspecialchars($row["Username"]); ?></span>
                                <br>
                                <span class="review-date">
                                    <?php echo date('F j, Y', strtotime($row["ReviewDate"])); ?>
                                </span>
                            </div>
                            <div class="rating">
                                <?php echo htmlspecialchars($row["Rating"]); ?>/5
                            </div>
                        </div>
                    </div>
                <?php endwhile; ?>
            <?php else: ?>
                <div class="no-reviews">
                    <p>No reviews have been posted yet.</p>
                </div>
            <?php endif; ?>
        </div>
    </div>

    <div class="footer">
        &copy; 2025 GameCore. All rights reserved.
    </div>
</body>
</html>
