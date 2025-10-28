<?php
/**
 * PHP Script for Form Processing
 * Generated with random filename
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Initialize an array to store form data
    $formData = array();
    
    // Process form fields
    if (isset($_POST['name'])) {
        $formData['name'] = htmlspecialchars(trim($_POST['name']), ENT_QUOTES, 'UTF-8');
    }
    
    if (isset($_POST['email'])) {
        $formData['email'] = htmlspecialchars(trim($_POST['email']), ENT_QUOTES, 'UTF-8');
    }
    
    if (isset($_POST['message'])) {
        $formData['message'] = htmlspecialchars(trim($_POST['message']), ENT_QUOTES, 'UTF-8');
    }
    
    // Validate required fields
    $errors = array();
    
    if (empty($formData['name'])) {
        $errors[] = "Name is required.";
    }
    
    if (empty($formData['email'])) {
        $errors[] = "Email is required.";
    } elseif (!filter_var($formData['email'], FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format.";
    }
    
    // If no errors, save data
    if (empty($errors)) {
        // Prepare data for saving
        $data = date('Y-m-d H:i:s') . " - " . 
                "Name: " . $formData['name'] . ", " . 
                "Email: " . $formData['email'] . ", " . 
                "Message: " . (isset($formData['message']) ? $formData['message'] : '') . 
                PHP_EOL;
        
        // Save to a file
        $logFile = 'form_submissions.txt';
        file_put_contents($logFile, $data, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Thank you, " . $formData['name'] . "! Your message has been received.</p>";
        echo "<p><a href='".$_SERVER['PHP_SELF']."'>Submit another form</a></p>";
    } else {
        // Display errors
        echo "<h2>Errors occurred:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo "<p><a href='javascript:history.back()'>Go back and fix errors</a></p>";
    }
} else {
    // Display the form if not submitted
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Form Example</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo $_SERVER['PHP_SELF']; ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5"></textarea>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>