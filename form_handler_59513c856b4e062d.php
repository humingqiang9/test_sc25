<?php
// Form processing script

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate input
    if (empty($name) || empty($email)) {
        $error = 'Name and email are required fields.';
    } else {
        // Process the form data (e.g., save to database, send email, etc.)
        $success = 'Form submitted successfully!';
        
        // Example: save to file
        $data = "Name: $name\nEmail: $email\nMessage: $message\n---\n";
        file_put_contents('form_submissions.txt', $data, FILE_APPEND | LOCK_EX);
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Form Handler</title>
</head>
<body>
    <h2>Contact Form</h2>
    <?php if (isset($error)): ?>
        <p style='color: red;'><?php echo $error; ?></p>
    <?php endif; ?>
    <?php if (isset($success)): ?>
        <p style='color: green;'><?php echo $success; ?></p>
    <?php endif; ?>
    
    <form method='post' action='<?php echo $_SERVER['PHP_SELF']; ?>'>
        <div>
            <label for='name'>Name:</label><br>
            <input type='text' id='name' name='name' required>
        </div>
        <div>
            <label for='email'>Email:</label><br>
            <input type='email' id='email' name='email' required>
        </div>
        <div>
            <label for='message'>Message:</label><br>
            <textarea id='message' name='message'></textarea>
        </div>
        <div>
            <input type='submit' value='Submit'>
        </div>
    </form>
</body>
</html>