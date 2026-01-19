<?php
session_start();

// Destroy session variables and session
session_unset();
session_destroy();

// Redirect to the home page
header("Location: home.php");
exit();
?>
