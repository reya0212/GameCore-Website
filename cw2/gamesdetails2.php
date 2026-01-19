<?php

// Database connection
$servername = "127.0.0.1";
$username = "root";
$password = "reya0228";
$db = "gaming_site";

$conn = new mysqli($servername, $username, $password, $db);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Get game ID from URL
$game_id = isset($_GET['id']) ? $_GET['id'] : 0;

// Fetch game details
$sql_game = "SELECT g.*, p.Name as PublisherName, p.Country as PublisherCountry, p.Website as PublisherWebsite 
             FROM Games g 
             LEFT JOIN Publishers p ON g.Publisher_ID = p.Publisher_ID 
             WHERE g.Game_ID = '$game_id'";
$result_game = $conn->query($sql_game);
$game = $result_game->fetch_assoc();

if (!$game) {
    die("Game not found.");
}

// Fetch reviews for the game with username
$sql_reviews = "SELECT r.*, u.Username 
              FROM Reviews r
              LEFT JOIN Users u ON r.User_ID = u.User_ID 
              WHERE r.Game_ID = '$game_id'";
$result_reviews = $conn->query($sql_reviews);

// Fetch similar games
$sql_similar = "SELECT * FROM Games WHERE Genre = '{$game['Genre']}' AND Game_ID != '$game_id' LIMIT 4";
$result_similar = $conn->query($sql_similar);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo htmlspecialchars($game['Title'] ?? 'Game Details'); ?> - GameCore Games</title>
    <link rel="stylesheet" href="css/mycss.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .content {
            max-width: 2000px;
            margin: auto;
            padding: 20px;
        }
        .game-details {
            display: flex;
            gap: 20px;
            margin-bottom: 40px;
        }
        .game-image img {
            width: 100%;
            max-width: 400px;
            border-radius: 8px;
        }
        .game-info {
            flex: 1;
            padding: 20px;
            background-color: #d4ede1;
            border-radius: 8px;
			  color: #114d2d; 
        }
        .game-info h1 {
            margin-bottom: 20px;
        }
        .publisher-info {
            margin-top: 20px;
            padding: 10px;
            background-color: #bde0d3;
            border-radius: 8px;
        }
        .reviews-section, .similar-games-section {
            margin-top: 40px;
        }
        .review {
    background-color: #e6f3ed; /* soft greenish background */
    color: #114d2d;
}
        .similar-games-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 20px;
        }
        .similar-game-card {
            text-align: center;
            color: #ffffff;
        }
        .similar-game-card img {
            width: 100%;
            height: auto;
            max-width: 200px;
            border-radius: 8px;
        }
        .view-more {
            margin-top: 10px;
            display: block;
            text-align: center;
            background-color: #007BFF;
            color: white;
            padding: 10px 15px;
            border-radius: 4px;
            text-decoration: none;
        }
        .view-more:hover {
            background-color: #0056b3;
        }
        .website-button {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 15px;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 5px;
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
<?php session_start(); // Start the session at the top of your page ?>
<div class="header">
		<div class="logo">
		  <a href="home.php"><img src="images/logo.png" alt="GameCore Logo"></a>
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
	
		<a href="home.php" >Home</a>
		<a href="about.php">About</a>
		<a href="explore.php">Explore</a>
		<a href="games2.php">Games</a>
		<a href="community.php">Reviews</a>
	  </div>

    <div class="content">
        <!-- Game Details Section -->
        <div class="game-details">
            <div class="game-image">
                <img src="images/<?php echo htmlspecialchars($game['Image']); ?>" alt="<?php echo htmlspecialchars($game['Title']); ?>">
            </div>
            <div class="game-info">
                <h2><?php echo htmlspecialchars($game['Title']); ?></h2>
                <p><strong>Genre:</strong> <?php echo htmlspecialchars($game['Genre']); ?></p>
                <p><strong>Release Date:</strong> <?php echo htmlspecialchars($game['ReleaseDate']); ?></p>
                <p><strong>Price:</strong> <?php echo htmlspecialchars($game['Price']); ?> AED</p>
                <div class="publisher-info">
                    <h3>Publisher Information</h3>
                    <p><strong>Name:</strong> <?php echo htmlspecialchars($game['PublisherName'] ?? 'Unknown'); ?></p>
                    <p><strong>Country:</strong> <?php echo htmlspecialchars($game['PublisherCountry'] ?? 'N/A'); ?></p>
                    <?php if (!empty($game['PublisherWebsite'])): ?>
                        <?php 
                        $website = $game['PublisherWebsite'];
                        // Add http:// if not present
                        if (!preg_match("~^(?:f|ht)tps?://~i", $website)) {
                            $website = "http://" . $website;
                        }
                        ?>
                        <a href="<?php echo htmlspecialchars($website); ?>" target="_blank" class="website-button">
                            Visit Publisher
                        </a>
						
                    <?php endif; ?>
                </div>
                
           
            </div>
        </div>

        <!-- Reviews Section -->
        <div class="reviews-section">
            <h1>Reviews for <?php echo htmlspecialchars($game['Title']); ?></h1>
            <?php if ($result_reviews->num_rows > 0): ?>
                <?php while ($review = $result_reviews->fetch_assoc()): ?>
                    <div class="review">
                        <p><strong>User:</strong> <?php echo htmlspecialchars($review['Username']); ?></p>
                        <p><?php echo htmlspecialchars($review['Comment']); ?></p>
                        <p><strong>Rating:</strong> <?php echo htmlspecialchars($review['Rating']); ?>/5</p>
                        <p><strong>Posted on:</strong> <?php echo htmlspecialchars($review['ReviewDate']); ?></p>
                    </div>
                <?php endwhile; ?>
            <?php else: ?>
                <p>No reviews for this game yet.</p>
            <?php endif; ?>
        </div>

        <!-- Similar Games Section -->
        <div class="similar-games-section">
            <h1>Similar Games</h1>
            <div class="similar-games-grid">
                <?php if ($result_similar->num_rows > 0): ?>
                    <?php while ($similar = $result_similar->fetch_assoc()): ?>
                        <div class="similar-game-card">
                            <img src="images/<?php echo htmlspecialchars($similar['Image']); ?>" alt="<?php echo htmlspecialchars($similar['Title']); ?>">
                            <h3><?php echo htmlspecialchars($similar['Title']); ?></h3>
                            <p><strong>Price:</strong> <?php echo htmlspecialchars($similar['Price']); ?> AED</p>
                            <a href="gamesdetails2.php?id=<?php echo $similar['Game_ID']; ?>" class="view-more">View More</a>
                        </div>
                    <?php endwhile; ?>
                <?php else: ?>
                    <p>No similar games found.</p>
                <?php endif; ?>
            </div>
        </div>
    </div>
    
    <div class="footer">
  &copy; 2025 GameCore. All rights reserved.
  </div>
</body>
</html>