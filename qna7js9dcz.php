<?php
// PHP Form Processing Script
// Random filename: qna7js9dcz.php

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
    // Validation
    $errors = array();
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save data
    if (empty($errors)) {
        // Prepare data for saving
        $formData = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        // Convert to JSON string
        $jsonString = json_encode($formData, JSON_PRETTY_PRINT);
        
        // Save to file (in a data directory)
        if (!file_exists('data')) {
            mkdir('data', 0777, true);
        }
        
        $filename = 'data/form_data_' . date('Y-m-d') . '.json';
        $existingData = array();
        
        // Read existing data if file exists
        if (file_exists($filename)) {
            $existingData = json_decode(file_get_contents($filename), true);
            if (!$existingData) {
                $existingData = array();
            }
        }
        
        // Append new data
        $existingData[] = $formData;
        
        // Save updated data
        file_put_contents($filename, json_encode($existingData, JSON_PRETTY_PRINT));
        
        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .success { color: green; }
                .error { color: red; }
                .back-link { margin-top: 20px; }
                a { color: #007cba; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h2>Form Submission Result</h2>
                <p class='success'>Thank you for your submission, " . htmlspecialchars($name) . "!</p>
                <p>Your message has been saved successfully.</p>
                <div class='back-link'>
                    <a href='javascript:history.back()'>&larr; Back to Form</a>
                </div>
            </div>
        </body>
        </html>";
    } else {
        // Error response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .error { color: red; }
                .back-link { margin-top: 20px; }
                a { color: #007cba; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h2>Form Submission Result</h2>
                <h3 class='error'>There were errors with your submission:</h3>
                <ul>";
        
        foreach ($errors as $error) {
            echo "<li class='error'>" . htmlspecialchars($error) . "</li>";
        }
        
        echo "</ul>
                <div class='back-link'>
                    <a href='javascript:history.back()'>&larr; Back to Form</a>
                </div>
            </div>
        </body>
        </html>";
    }
} else {
    // Display form if not submitted
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 20px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 120px; resize: vertical; }
            button { background-color: #007cba; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
            button:hover { background-color: #005a87; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h2>Contact Form</h2>
            <form method='post' action='" . htmlspecialchars($_SERVER['PHP_SELF']) . "'>
                <div class='form-group'>
                    <label for='name'>Name *</label>
                    <input type='text' id='name' name='name' required>
                </div>
                <div class='form-group'>
                    <label for='email'>Email *</label>
                    <input type='email' id='email' name='email' required>
                </div>
                <div class='form-group'>
                    <label for='message'>Message *</label>
                    <textarea id='message' name='message' placeholder='Enter your message here...' required></textarea>
                </div>
                <button type='submit'>Submit</button>
            </form>
        </div>
    </body>
    </html>";
}
?>