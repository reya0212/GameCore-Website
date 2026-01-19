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

// Filter and search parameters
$search = isset($_GET['search']) ? $_GET['search'] : '';
$min_price = isset($_GET['min_price']) ? $_GET['min_price'] : '';
$max_price = isset($_GET['max_price']) ? $_GET['max_price'] : '';
$sort = isset($_GET['sort']) ? $_GET['sort'] : '';

// Base SQL query
$sql = "SELECT * FROM Games WHERE 1=1";

// Add search condition
if (!empty($search)) {
    $sql .= " AND Title LIKE ?";
    $search_param = "%$search%";
}

// Add price filter condition
if (!empty($min_price)) {
    $sql .= " AND Price >= ?";
}
if (!empty($max_price)) {
    $sql .= " AND Price <= ?";
}



// Add sorting
switch ($sort) {
    case 'price_desc':
        $sql .= " ORDER BY Price DESC";
        break;
    case 'price_asc':
        $sql .= " ORDER BY Price ASC";
        break;
    case 'year_desc':
        $sql .= " ORDER BY ReleaseDate DESC";
        break;
    case 'year_asc':
        $sql .= " ORDER BY ReleaseDate ASC";
        break;
}

// Prepare and execute the query
$stmt = $conn->prepare($sql);

// Bind parameters dynamically
$types = "";
$params = [];

if (!empty($search)) {
    $types .= "s";
    $params[] = &$search_param;
}
if (!empty($min_price)) {
    $types .= "d";
    $params[] = &$min_price;
}
if (!empty($max_price)) {
    $types .= "d";
    $params[] = &$max_price;
}


if (!empty($types)) {
    $stmt->bind_param($types, ...$params);
}

$stmt->execute();
$result = $stmt->get_result();

?>

 <!DOCTYPE html>
 <html lang="en">

 <head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>GameCore Games</title>
  <link rel="stylesheet" href="css/mycss.css">
  <style>
  .content-wrapper {

  display: flex;
  }
  

  .games-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(175px, 1fr));
  gap: 20px;
  padding: 20px;
  flex: 3;
  }

  .game-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
  }

  .game-card a:hover {
  background-color: #0056b3;
  }

  .game-card {
  border: 1px solid #ddd;
  padding: 15px;
  border-radius: 10px;
  text-align: center;
  background-color: #93E9BE;
  }

  .game-card img {
  width: 100%;
  height: 200px;
  object-fit: cover;
  border-radius: 10px;
  }

  .game-card h3 {
    margin: 10px 0;
    font-size: 18px;
    color: #114d2d; /* Updated text color */
}

.game-card p {
    margin: 5px 0;
    font-size: 14px;
    color: #114d2d; /* Updated text color */
}


  .game-card a {
  display: block;
  margin-top: 10px;
  padding: 8px;
  background-color: #007bff;
  color: white;
  text-decoration: none;
  border-radius: 5px;
  transition: background-color 0.2s;
  }

  .search-results-message {
  margin: 20px 0;
  padding: 15px;
  background-color: #f0f0f0;
  border-radius: 5px;
  border-left: 4px solid #007bff;
  }

  .search-results-message p {
  margin: 0;
  font-size: 16px;
  color: #333;
  }
  

  .filter-form {
  width: 200px; /* Fixed width for consistency */
  margin-left: 20px; /* Add space from the grid */
  padding: 10px; /* Reduce padding */
  background-color: white; /* Background color for visibility */
  color: black; /* Text color */
  border-radius: 8px;
  border: 1px solid #ddd;
  height: 500px; /* Set automatic height based on content */
  display: flex;
  flex-direction: column; /* Stack items vertically */
  gap: 10px; /* Add consistent gap between elements */
text-align : left;
}

.filter-form h3 {
  font-size: 14px; /* Smaller font size */
  margin-bottom: 5px;
}

.filter-form label {
  font-size: 12px; /* Smaller labels */
}

.filter-form input[type="text"] {
  width: 75%; /* Smaller input fields */
  margin-bottom: 5px;
  padding: px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
.filter-form input[type="radio"] {
  margin-right: px;
}

.filter-form button {
  padding: 8px 10px;
  background-color: orange;
  color: white;
  font-size: 14px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  
}

.filter-form button:hover {
  background-color: darkorange;
}

  </style>
 </head>

 <body>
<?php session_start(); ?>

<div class="header">
		<div class="logo">
		  <a href="home.php"><img src="images/logo.png" alt="GameCore Logo"></a>
		</div>
		<div class="title"><i><b>
		 ~~Check out our available games~~</i></b>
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
		<a href="games2.php" class= "currentpage">Games</a>
		<a href="community.php">Reviews</a>
	  </div>

  <div class="content">
  <h1>Games</h1>

  <form method="GET" action="">
  <input type="text" name="search" placeholder="Search for a game..."
  value="<?php echo htmlspecialchars($search); ?>">
  <button type="submit">Search</button>
  </form>

  <?php if (!empty($search)): ?>
  <div class="search-results-message">
  <p>Search results for "<?php echo htmlspecialchars($search); ?>": <?php echo $result->num_rows; ?>
  games found</p>
  </div>
  <?php endif; ?>

  <div class="content-wrapper">
  <div class='games-grid'>
  <?php if ($result->num_rows > 0): ?>
  <?php while ($row = $result->fetch_assoc()): ?>
  <div class='game-card'>
  <img src='images/<?php echo htmlspecialchars($row["Image"]); ?>' alt='Game Image'>
  <h3><?php echo htmlspecialchars($row["Title"]); ?></h3>
  <p><strong>Genre:</strong> <?php echo htmlspecialchars($row["Genre"]); ?></p>
  <p><strong>Release Date:</strong> <?php echo htmlspecialchars($row["ReleaseDate"]); ?></p>
  <p><strong>Price:</strong> <?php echo htmlspecialchars($row["Price"]); ?> AED</p>
  <a href='gamesdetails2.php?id=<?php echo urlencode($row["Game_ID"]); ?>'>View More</a>
  </div>
  <?php endwhile; ?>
  <?php else: ?>
  <p>No games found</p>
  <?php endif; ?>
  </div>
  <form method="GET" action="" class="filter-form">
  <input type="hidden" name="search" value="<?php echo htmlspecialchars($search); ?>">

  <h3>Price</h3>
  <input type="radio" name="sort" value="price_desc" <?php if ($sort=="price_desc" ) echo 'checked' ; ?>>Highest to
  Lowest<br>
  <input type="radio" name="sort" value="price_asc" <?php if ($sort=="price_asc" ) echo 'checked' ; ?>>Lowest to
  Highest<br>

  <label for="min_price">Min:</label>
  <input type="text" id="min_price" name="min_price" value="<?php echo htmlspecialchars($min_price); ?>">
  <label for="max_price">Max:</label>
  <input type="text" id="max_price" name="max_price" value="<?php echo htmlspecialchars($max_price); ?>">

  <h3>Year</h3>
  <input type="radio" name="sort" value="year_desc" <?php if ($sort=="year_desc" ) echo 'checked' ; ?>>Newest to
  Oldest<br>
  <input type="radio" name="sort" value="year_asc" <?php if ($sort=="year_asc" ) echo 'checked' ; ?>>Oldest to
  Newest<br>


  <button type="submit">Apply Filters</button>
  </form>
  </div>
  </div>
  </div>

<div class= 'footer'>
    <p>&copy; 2025 GameCore. All rights reserved.</p>
  </div>

 </body>

 </html>

 <?php $stmt->close(); $conn->close(); ?>
