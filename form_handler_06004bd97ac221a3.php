<?php
/**
 * Form Processing Script
 * Handles form submissions and saves data
 */

// Generate a random filename for our script
$random_filename = 'form_handler_' . bin2hex(random_bytes(8)) . '.php';

// Set content type to HTML for response
header('Content-Type: text/html; charset=utf-8');

// Process form if it's a POST request
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $form_data = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        // Sanitize input data
        if (is_array($value)) {
            $form_data[$key] = array_map('htmlspecialchars', $value);
        } else {
            $form_data[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Create a response message
    $message = "Form submitted successfully! Data received:\n";
    foreach ($form_data as $field => $value) {
        if (is_array($value)) {
            $message .= "$field: " . implode(', ', $value) . "\n";
        } else {
            $message .= "$field: $value\n";
        }
    }
    
    // Save form data to a file
    $data_file = 'form_submissions_' . date('Y-m-d') . '.txt';
    file_put_contents($data_file, $message . "\n" . str_repeat('-', 40) . "\n", FILE_APPEND | LOCK_EX);
    
    // Output success message
    echo "<h2>Form Submission Result</h2>";
    echo "<pre>$message</pre>";
    echo '<a href="./">Return to form</a>';
} else {
    // Display a sample form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea, select { width: 100%; padding: 8px; box-sizing: border-box; }
            button { background: #007cba; color: white; padding: 10px 20px; border: none; cursor: pointer; }
            button:hover { background: #005a87; }
        </style>
    </head>
    <body>
        <h1>Sample Form</h1>
        <form method="post" action="">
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
            
            <div class="form-group">
                <label for="subject">Subject:</label>
                <select id="subject" name="subject">
                    <option value="general">General Inquiry</option>
                    <option value="support">Support</option>
                    <option value="feedback">Feedback</option>
                </select>
            </div>
            
            <button type="submit">Submit Form</button>
        </form>
    </body>
    </html>
    <?php
}
?>