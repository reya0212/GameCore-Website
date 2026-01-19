<?php session_start(); 
$servername = "127.0.0.1";
$username = "root";
$password = "reya0228";
$db = "gaming_site";

$conn = new mysqli($servername, $username, $password, $db);
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql_best = "SELECT * FROM Games ORDER BY SalesCount DESC LIMIT 4";
$result_best = $conn->query($sql_best);

$sql_new = "SELECT * FROM Games ORDER BY ReleaseDate DESC LIMIT 4";
$result_new = $conn->query($sql_new);
?>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <link rel="stylesheet" href="css/mycss.css">
  <title>GameCore Home</title>
  <style>
    body {
      margin: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #0a0f0f;
    }

    .banner_section {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      padding: 60px 40px;
      background: linear-gradient(135deg, #003a4d, #001f2d);
    }

    .banner_image {
      flex: 1;
      max-width: 400px;
      text-align: center;
    }

    .banner_image img {
      max-width: 100%;
      border-radius: 12px;
      box-shadow: 0 0 20px rgba(147, 233, 190, 0.4);
    }

    .banner_content {
      flex: 2;
      padding-left: 40px;
      color: #d3f6ee;
    }

    .banner_taital {
      font-size: 40px;
      font-weight: bold;
      color: #93E9BE;
      margin-bottom: 20px;
    }

    .banner_text {
      font-size: 18px;
      line-height: 1.6;
    }

    .see_bt a {
      display: inline-block;
      margin-top: 20px;
      padding: 10px 22px;
      background-color: #007bff;
      color: white;
      text-decoration: none;
      border-radius: 8px;
      transition: background-color 0.3s ease;
    }

    .see_bt a:hover {
      background-color: #0056b3;
    }

    .title {
      font-family: 'Orbitron', sans-serif;
      font-size: 32px;
      color: #93E9BE;
      text-shadow: 0 0 6px #00ffc8, 0 0 12px #00ffc8, 0 0 24px #00ffc8;
      white-space: nowrap;
      overflow: hidden;
      width: 100%;
      box-sizing: border-box;
      padding: 15px 0;
      position: relative;
    }

    .title span {
      display: inline-block;
      animation: scroll-left-right 10s linear infinite;
      padding-right: 20%;
      padding-left: 20%;
    }

    @keyframes scroll-left-right {
      0% {
        transform: translateX(-100%);
      }
      100% {
        transform: translateX(100%);
      }
    }

    section {
      padding: 40px;
    }

    section h2 {
      font-size: 26px;
      color: #93E9BE;
      margin-bottom: 20px;
      border-left: 5px solid #6edbb3;
      padding-left: 12px;
      text-align: left;
    }

    .games-grid {
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
      gap: 24px;
    }

    .game-card {
      background-color: #0d1a26;
      border: 1px solid #1a2d40;
      border-radius: 12px;
      overflow: hidden;
      box-shadow: 0 6px 12px rgba(0,0,0,0.5);
      padding: 16px;
      width: 220px;
      text-align: center;
      transition: transform 0.3s ease;
    }

    .game-card:hover {
      transform: translateY(-5px);
    }

    .game-card img {
      width: 100%;
      height: 140px;
      object-fit: cover;
      border-radius: 8px;
      margin-bottom: 12px;
    }

    .game-card h3 {
      font-size: 20px;
      color: #007bff;
      margin: 10px 0;
    }

    .game-card p {
      font-size: 16px;
      color: #d3f6ee;
    }

    .btn {
      display: inline-block;
      margin-top: 10px;
      padding: 8px 16px;
      background-color: #93E9BE;
      color: #0a0f0f;
      text-decoration: none;
      font-weight: bold;
      border-radius: 8px;
      transition: background-color 0.3s ease;
    }

    .btn:hover {
      background-color: #6edbb3;
    }

    .reviews-grid {
      display: flex;
      gap: 24px;
      flex-wrap: wrap;
      justify-content: center;
    }

    .review-card {
      background-color: #0d1a26;
      border: 1px solid #1a2d40;
      border-radius: 12px;
      padding: 20px;
      max-width: 300px;
      color: #d3f6ee;
      box-shadow: 0 6px 12px rgba(0,0,0,0.4);
    }

    .review-card .stars {
      font-size: 20px;
      margin-bottom: 10px;
      color: gold;
    }

    .review-card .reviewer {
      font-weight: bold;
      margin-bottom: 8px;
    }

    .review-card .review-text {
      font-size: 15px;
      line-height: 1.4;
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
		  <a href="home.php" class='currentclass'><img src="images/logo.png" alt="GameCore Logo"></a>
		</div>
		<div class="title">
		  <span>Join Us today for your own personalized GameCore Merch!!!</span>
		</div>
	      <div class="auth">
        <?php if (isset($_SESSION['Username'])): ?>
            <!-- If the user is logged in, show their username and a logout link -->
            <span>Welcome, <?php echo htmlspecialchars($_SESSION['Username']); ?></span> | 
            <a href="logout.php"><span>Logout</span></a>
        <?php else: ?>
            <!-- If the user is not logged in, show Login and Sign Up links -->
            <a href="login.php" class="currentpage"><span>Login</span></a>|<a href="signup.php"><span>SignUp</span></a>
        <?php endif; ?>
    </div>
	</div>

	  <div class="menu">
		
		<a href="home.php" class= 'currentpage'>Home</a>
		<a href="about.php">About</a>
		<a href="explore.php">Explore</a>
		<a href="games2.php">Games</a>
		<a href="community.php">Reviews</a>
	  </div>

  <main>
    <div class="banner_section">
      <div class="banner_image">
        <img src="images/hp.gif" alt="Game Showcase">
      </div>
      <div class="banner_content">
        <div class="banner_taital">Welcome <br>to GameCore!</div>
        <p class="banner_text">
          We’re more than just a gaming website—we’re an immersive playground where players, 
          creators, and curious adventurers come together to compete, collaborate, and explore.
          <br><br>
          Join a thriving community that’s constantly leveling up.
        </p>
        <div class="see_bt"><a href="about.php">See More</a></div>
      </div>
    </div>

    <!-- Best Sellers -->
    <section class="best-sellers">
      <h2>Best Sellers</h2>
      <div class="games-grid">
        <?php while ($game = $result_best->fetch_assoc()) : ?>
          <div class="game-card">
            <img src="images/<?= $game['Image'] ?>" alt="<?= $game['Title'] ?>">
            <h3><?= $game['Title'] ?></h3>
            <p>Price: <?= $game['Price'] ?> AED</p>
            <a href="gamesdetails2.php?id=<?= $game['Game_ID'] ?>" class="btn">View More</a>
          </div>
        <?php endwhile; ?>
      </div>
    </section>

    <!-- New Arrivals -->
    <section class="new-arrivals">
      <h2>New Arrivals</h2>
      <div class="games-grid">
        <?php while ($game = $result_new->fetch_assoc()) : ?>
          <div class="game-card">
            <img src="images/<?= $game['Image'] ?>" alt="<?= $game['Title'] ?>">
            <h3><?= $game['Title'] ?></h3>
            <p>Price: <?= $game['Price'] ?> AED</p>
            <a href="gamesdetails2.php?id=<?= $game['Game_ID'] ?>" class="btn">View More</a>
          </div>
        <?php endwhile; ?>
      </div>
    </section>

    <!-- Reviews -->
    <section class="reviews-section">
      <h2>Customer Reviews</h2>
      <div class="reviews-grid">
        <div class="review-card">
          <div class="stars">⭐️⭐️⭐️⭐️⭐️</div>
          <p class="reviewer">Customer: Alyssa M.</p>
          <p class="review-text">“Absolutely love GameCore! The selection of games is great and checkout was super smooth. Got my game key instantly. Definitely my go-to for all things gaming!”</p>
        </div>
        <div class="review-card">
          <div class="stars">⭐️⭐️⭐️⭐️</div>
          <p class="reviewer">Customer: Zaid R.</p>
          <p class="review-text">“Great site with solid prices and a sleek interface. Just wish the cart could save items a bit longer. Otherwise, fantastic experience!”</p>
        </div>
        <div class="review-card">
          <div class="stars">⭐️⭐️⭐️</div>
          <p class="reviewer">Customer: Riya K.</p>
          <p class="review-text">“Decent service overall. Delivery was fast, but I had trouble applying a discount code. Support was responsive, though, so that’s a plus.”</p>
        </div>
      </div>
    </section>
  </main>

  <footer>
    <p>&copy; 2025 GameCore. All rights reserved.</p>
  </footer>
</body>
</html>
