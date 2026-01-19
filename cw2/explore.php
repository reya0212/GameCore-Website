
<?php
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

// Get distinct genres
$sql_genres = "SELECT DISTINCT Genre FROM Games ORDER BY Genre";
$result_genres = $conn->query($sql_genres);

// Get selected genre from query parameter
$selected_genre = isset($_GET['genre']) ? $_GET['genre'] : '';

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shop Now!</title>
    <link rel="stylesheet" href="css/mycss.css">
    <style>
    .explore-section {
        margin: 40px 0;
    }

    .genre-heading {
        font-size: 24px;
        margin-bottom: 20px;
        padding-left: 20px;
    }

    .games-row {
        display: flex;
        overflow-x: auto;
        padding: 20px;
        gap: 20px;
        scrollbar-width: thin;
        scrollbar-color: #888 #f1f1f1;
    }

    .games-row::-webkit-scrollbar {
        height: 8px;
    }

    .games-row::-webkit-scrollbar-track {
        background: #f1f1f1;
        border-radius: 4px;
    }

    .games-row::-webkit-scrollbar-thumb {
        background: #888;
        border-radius: 4px;
    }

    .games-row::-webkit-scrollbar-thumb:hover {
        background: #555;
    }

    .game-card {
        flex: 0 0 250px;
        border: 1px solid #ddd;
        padding: 15px;
        border-radius: 10px;
        background-color: #93E9BE;
        transition: transform 0.2s;
    }

    .game-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    }

    .game-card img {
        width: 100%;
        height: 150px;
        object-fit: cover;
        border-radius: 8px;
    }

    .game-card h3 {
        margin: 10px 0;
        font-size: 18px;
        color: #333;
    }

    .game-card p {
        margin: 5px 0;
        font-size: 14px;
        color: #666;
    }

    .game-card a {
        display: block;
        margin-top: 10px;
        padding: 8px;
        background-color: #007bff;
        color: white;
        text-decoration: none;
        border-radius: 5px;
        text-align: center;
        transition: background-color 0.2s;
    }

    .game-card a:hover {
        background-color: #0056b3;
    }

    .scroll-buttons {
        display: flex;
        justify-content: flex-end;
        gap: 10px;
        margin-bottom: 10px;
        padding-right: 20px;
    }

    .scroll-button {
        padding: 5px 15px;
        background-color: #007bff;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }

    .scroll-button:hover {
        background-color: #0056b3;
    }

    /* New dropdown styles */
    .dropdown {
        position: relative;
        display: inline-block;
    }

    .dropdown-content {
        display: none;
        position: absolute;
        background-color: #f9f9f9;
        min-width: 160px;
        box-shadow: 0px 8px 16px 0px rgba(0, 0, 0, 0.2);
        z-index: 1;
        border-radius: 4px;
    }

    .dropdown-content a {
        color: black;
        padding: 12px 16px;
        text-decoration: none;
        display: block;
        text-align: left;
    }

    .dropdown-content a:hover {
        background-color: #f1f1f1;
    }

    .dropdown:hover .dropdown-content {
        display: block;
    }

    /* Style for instructions text */
    .instructions {
        color: #ffffff; /* White for readability */
        font-size: 2rem;
        text-align: center;
        margin-top: 200px;
        margin-bottom: 200px;
        background-color: #39c379; /* Good shade of green */
        padding: 40px;
        border-radius: 8px;
    }

    .h1 {
        margin-top: 100px;
    }
	
    </style>
</head>

<body>
<?php session_start(); // Start the session at the top of your page ?>

<div class="header">
    <div class="logo">
        <a href="home.php"><img src="images/logo.png" alt="GameCore Logo" style="height: 80px;"></a>
	
    </div>
	<div class="title" align='center'><b>~~  Explore Games by Genres ~~ </b> </div>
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
    <a href="about.php">About</a>

    <div class="dropdown">
        <a href="explore.php" class="currentpage">Explore</a>
        <div class="dropdown-content">
            <?php
            // Reset the genres result pointer
            $result_genres->data_seek(0);
            while ($genre_row = $result_genres->fetch_assoc()) : ?>
                <a href="explore.php?genre=<?php echo urlencode($genre_row['Genre']); ?>"><?php echo htmlspecialchars($genre_row['Genre']); ?></a>
            <?php endwhile; ?>
        </div>
    </div>
    <a href="games2.php">Games</a>
    <a href="community.php">Reviews</a>
</div>

<div class="content">
    

    <?php
    if (!empty($selected_genre)) {
        $sql_games = "SELECT * FROM Games WHERE Genre = '$selected_genre'";
        $result_games = $conn->query($sql_games);

        if ($result_games->num_rows > 0) {
            ?>
            <div class="explore-section">
                <h1 class="genre-heading"><?php echo htmlspecialchars($selected_genre); ?></h1>
                <div class="games-row">
                    <?php while ($game = $result_games->fetch_assoc()) : ?>
                        <div class="game-card">
                            <img src="images/<?php echo htmlspecialchars($game["Image"]); ?>"
                                 alt="<?php echo htmlspecialchars($game["Title"]); ?>">
                            <h3><?php echo htmlspecialchars($game["Title"]); ?></h3>
                            <p><strong>Release Date:</strong> <?php echo htmlspecialchars($game["ReleaseDate"]); ?></p>
                            <p><strong>Price:</strong> <?php echo htmlspecialchars($game["Price"]); ?> AED</p>
                          

                            <a href="gamesdetails2.php?id=<?php echo urlencode($game["Game_ID"]); ?>">View More</a>
                        </div>
                    <?php endwhile; ?>
                </div>
            </div>
            <?php
        } else {
            echo "<p>No games found for the genre: " . htmlspecialchars($selected_genre) . "</p>";
        }
    } else {
        echo "<p class='instructions'>Please select a genre from the dropdown menu to explore games and buy.</p>";
    }
    ?>
</div>

<div class= 'footer'>
    <p>&copy; 2025 GameCore. All rights reserved.</p>
  </div>

</body>
</html>

<?php $conn->close(); ?>
