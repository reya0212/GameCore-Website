<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
	 <link rel="stylesheet" href="css/mycss.css">
    <title>GameCore - About Us</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: px;
            line-height: 1.6;
        }
        nav {
            background: #3508da;
            padding: px;
            margin-bottom: 30px;
        }
        nav a {
            color: #1bca0b;
            text-decoration: none;
            margin: 0 15px;
        }
        .banner_section {
            margin: 40px 30px;
            padding: 30px;
            background: #002b36;
            border-radius: 8px;
        }
        .banner_taital {
            font-size: 24px;
            margin-bottom: 20px;
            color: lemonchiffon ;
        }
        .footer_section {
            background: #333;
            color: white;
            padding: 20px;
            margin-top: 50px;
        }
        .testimonials {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
            margin: 40px 0;
        }
        .testimonial-card {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .testimonial-author {
            font-weight: bold;
            margin-top: 15px;
        }
		body {background-image: url("images/reviewpage.jpg");}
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
        <a href="home.php"><img src="images/logo.png" alt="GameCore Logo" style="height: 80px;"></a></div>
	
    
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
    <a href="about.html" class = "currentpage">About</a>
    <a href="explore.php">Explore</a>
    <a href="games2.php">Games</a>
    <a href="community.php">Reviews</a>
  </div>
 
    <div class="banner_section">
        <div class="banner_taital">About Us</div>
        <p>Hey there, gamer! Welcome to GameCore! We're more than a platform; we're a thriving space for players, creators, and innovators to connect and grow. From deep dives into the latest titles to lively discussions and community events, GameCore is where your passion for gaming finds its home.</p>
    </div>

    <div class="banner_section">
        <div class="banner_taital">Our Story</div>
        <p>Established in 2025 by a passionate team of gaming enthusiasts — Aakash Ayagriva, Reya Bhatnagar, and Zamien Naimah Kalleda — GameCore was founded on a shared love for games. What began as a collaborative side project between an indie developer, a pro gamer, and a modding community leader quickly evolved into a thriving platform dedicated to creativity, connection, and the ever-evolving world of gaming.</p>
    </div>

    <div class="banner_section">
        <div class="banner_taital">Our Mission</div>
        <p>At GameCore, our mission is to inspire and connect people through the power of gaming. We believe games have the ability to entertain, educate, and empower — sparking creativity, building community, and pushing the boundaries of imagination. We're committed to offering a diverse range of content and experiences that reflect the passion, interests, and voices of our ever-growing gaming community.</p>
    </div>

    <div class="banner_section">
        <div class="banner_taital">Our Laws and Policies</div>
        <h2>Data Protection, Legal & Ethical Compliance</h2>
  <p>
    At <strong>GameCore</strong>, we are deeply committed to operating with integrity, transparency, and respect for our users' rights.
    As a digital platform serving a global audience, we recognize the importance of upholding professional, legal, and ethical
    standards — particularly when it comes to user data protection.
  </p>

  <h3>General Data Protection Regulation (GDPR)</h3>
  <p>
    Although <strong>GameCore</strong> is based in the United Arab Emirates, we welcome users from all around the world, including the
    European Union. As such, we adhere to the principles set out by the <strong>General Data Protection Regulation (GDPR)</strong> — a robust EU
    law designed to safeguard personal data and privacy.
  </p>
  <ul>
    <li>Granting control over their personal data</li>
    <li>Ensuring transparency in how data is collected, used, and shared</li>
    <li>Mandating clear legal justifications for data processing</li>
    <li>Enforcing strong penalties for non-compliance</li>
  </ul>
  <p>
    At GameCore, we are committed to:
    <ul>
      <li>Informing users clearly about the data we collect and why</li>
      <li>Allowing access, correction, deletion, or transfer of personal data</li>
      <li>Respecting user choices regarding marketing and profiling</li>
      <li>Offering control over automated decisions and recommendation systems</li>
    </ul>
  </p>
  <p>
    We maintain a comprehensive Privacy Policy that outlines these rights and our responsibilities in detail.
  </p>

  <h3>🇦🇪 UAE Personal Data Protection Law (PDPL)</h3>
  <p>
    As a UAE-based platform, we also strictly comply with the <strong>Federal Decree-Law No. 45 of 2021</strong> on the Protection of
    Personal Data (PDPL). This framework defines the lawful use, processing, and storage of personal data within the UAE and aligns
    closely with international best practices.
  </p>
  <p>
    GameCore ensures that:
    <ul>
      <li>Users consent to data use via our Terms & Conditions</li>
      <li>Personal data is handled responsibly and transparently</li>
      <li>Users have the right to correct, restrict, or stop data usage</li>
      <li>Data shared with third parties is protected and disclosed responsibly</li>
    </ul>
  </p>

  <h2>User Data Rights at GameCore</h2>

  <h4>Right to Be Informed</h4>
  <p>
    We explain what data is collected, how it's used, who it’s shared with, and how long it’s retained — all available in our
    Privacy Policy.
  </p>

  <h4>Right to Access</h4>
  <p>
    Users can request to view their personal data at any time via their account dashboard, including purchase history and payment
    methods.
  </p>

  <h4>Right to Rectification</h4>
  <p>
    You can update inaccurate or outdated personal data directly through your profile settings.
  </p>

  <h4>Right to Object</h4>
  <p>
    You may opt out of data processing for marketing purposes by unsubscribing from emails or disabling personalized product
    recommendations.
  </p>

  <h4>Rights Regarding Automated Decisions & Profiling</h4>
  <p>
    GameCore uses recommendation algorithms based on your purchase history and preferences. You can request insight into how these
    decisions are made and opt out if preferred.
  </p>

  <h4>Right to Erasure ("Right to Be Forgotten")</h4>
  <p>
    You may delete your GameCore account to remove personal data, except where retention is required for legal or financial
    purposes.
  </p>

  <h4>Right to Data Portability</h4>
  <p>
    Users can download their personal data from their profile in a structured, machine-readable format.
  </p>

  <h4>Right to Restrict Processing</h4>
  <p>
    Users may request a temporary halt to data processing while data accuracy is being verified or if they choose to suspend
    marketing and personalization features.
  </p>

  <p>
    For more information or to exercise your rights, you may contact our Data Protection Officer at
    <a href="mailto:as4019@live.mdx.ac.uk">as4019@live.mdx.ac.uk</a>.
  </p>
</section>

    </div>

 

    <footer>
        <p>&copy; 2025 GameCore. All rights reserved.</p>
    </footer>
</body>
</html>
