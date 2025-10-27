<?php
/**
 * MySQL Database Connection Script
 * This script demonstrates how to connect to a MySQL database using PHP
 */

// Database configuration
$servername = "localhost";  // Change this to your MySQL server address
$username = "your_username"; // Change this to your MySQL username
$password = "your_password"; // Change this to your MySQL password
$database = "your_database"; // Change this to your database name

try {
    // Create a new PDO instance
    $pdo = new PDO("mysql:host=$servername;dbname=$database", $username, $password);
    
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "Connected successfully to MySQL database!";
    
    // You can add your database operations here
    // For example:
    // $stmt = $pdo->query("SELECT * FROM your_table");
    // $results = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
} catch(PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage();
}

// Close the connection (optional, as it will close automatically at the end of the script)
$pdo = null;
?>