<?php
$servername = "localhost";
$username = "root";      // غيّر حسب إعداداتك
$password = "";          // غيّر حسب إعداداتك
$dbname = "clinicdesk_db";

$conn = mysqli_connect($servername, $username, $password, $dbname);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}
$conn = new mysqli("localhost", "root", "", "clinicdesk_db");
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

?>
