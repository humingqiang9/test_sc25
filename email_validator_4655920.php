<?php
/**
 * Function to validate an email address
 * @param string $email The email address to validate
 * @return bool True if the email is valid, false otherwise
 */
function validateEmail($email) {
    // First, check if the email has a valid format using filter_var
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        return false;
    }
    
    // Additional check: ensure the domain exists
    $domain = substr(strrchr($email, "@"), 1);
    
    // Check if the domain has valid MX records or at least an A record
    if (!checkdnsrr($domain, "MX") && !checkdnsrr($domain, "A")) {
        return false;
    }
    
    return true;
}

// Alternative simpler function that only uses filter_var
function simpleValidateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Example usage:
// echo validateEmail("test@example.com") ? "Valid" : "Invalid";
// echo simpleValidateEmail("test@example.com") ? "Valid" : "Invalid";
?>
