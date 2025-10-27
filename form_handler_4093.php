<?php
// Form processing script

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define the form HTML to display
function showForm() {
    echo '
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 50px; }
            form { max-width: 400px; margin: 0 auto; }
            input, textarea { width: 100%; padding: 8px; margin: 5px 0; }
            input[type="submit"] { background: #4CAF50; color: white; border: none; cursor: pointer; }
            input[type="submit"]:hover { background: #45a049; }
        </style>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="POST" action="">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="4"></textarea>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>';
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize input data
    $name = isset($_POST['name']) ? htmlspecialchars(trim($_POST['name'])) : '';
    $email = isset($_POST['email']) ? htmlspecialchars(trim($_POST['email'])) : '';
    $message = isset($_POST['message']) ? htmlspecialchars(trim($_POST['message'])) : '';
    
    // Validation
    $errors = [];
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    if (empty($email) || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Valid email is required";
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Here you could save to database, send email, etc.
        
        // For demonstration, we'll save to a text file
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Convert to string format
        $entry = "Name: " . $data['name'] . "\n";
        $entry .= "Email: " . $data['email'] . "\n";
        $entry .= "Message: " . $data['message'] . "\n";
        $entry .= "Timestamp: " . $data['timestamp'] . "\n";
        $entry .= "---\n";
        
        // Save to file
        file_put_contents('form_submissions.txt', $entry, FILE_APPEND | LOCK_EX);
        
        // Show success message
        echo '<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submitted</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .success { color: green; }
            </style>
        </head>
        <body>
            <div class="success">
                <h2>Form Submitted Successfully!</h2>
                <p>Name: ' . $name . '</p>
                <p>Email: ' . $email . '</p>
                <p>Message: ' . nl2br($message) . '</p>
                <p><a href="">Submit another form</a></p>
            </div>
        </body>
        </html>';
    } else {
        // Show errors and the form again
        echo '<!DOCTYPE html>
        <html>
        <head>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .error { color: red; }
            </style>
        </head>
        <body>';
        
        foreach ($errors as $error) {
            echo '<div class="error">Error: ' . $error . '</div>';
        }
        
        echo '<p><br><a href="">Go back to form</a></p></body></html>';
        showForm();
    }
} else {
    // Show the form if not submitted
    showForm();
}
?>
