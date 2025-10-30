<?php
/**
 * Form Handler Script
 * Processes form data and saves it to a file with a random name
 */

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }
    
    // Generate a random filename
    $randomFileName = 'form_data_' . uniqid() . '.txt';
    $filePath = __DIR__ . '/' . $randomFileName;
    
    // Prepare data to save
    $output = "Form Submission Data:\n";
    $output .= "Timestamp: " . date('Y-m-d H:i:s') . "\n";
    $output .= "------------------------\n";
    
    foreach ($formData as $key => $value) {
        $output .= "$key: $value\n";
    }
    
    $output .= "------------------------\n\n";
    
    // Save form data to file
    if (file_put_contents($filePath, $output)) {
        echo "Form data successfully saved to: $randomFileName\n";
    } else {
        echo "Error saving form data.\n";
    }
    
    // Display the submitted data
    echo "<h2>Submitted Data:</h2>\n";
    foreach ($formData as $key => $value) {
        echo "<p><strong>" . $key . ":</strong> " . $value . "</p>\n";
    }
} else {
    // Display a simple form for testing
    echo '<!DOCTYPE html>
    <html>
    <head>
        <title>Form Handler Test</title>
    </head>
    <body>
        <h2>Test Form</h2>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>';
}
?>