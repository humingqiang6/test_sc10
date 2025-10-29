<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    $errors = [];

    // Example: Process common form fields
    if (isset($_POST['name'])) {
        $formData['name'] = filter_input(INPUT_POST, 'name', FILTER_SANITIZE_STRING);
        if (empty($formData['name'])) {
            $errors[] = "Name is required";
        }
    }

    if (isset($_POST['email'])) {
        $formData['email'] = filter_input(INPUT_POST, 'email', FILTER_SANITIZE_EMAIL);
        if (!filter_var($formData['email'], FILTER_VALIDATE_EMAIL)) {
            $errors[] = "Valid email is required";
        }
    }

    if (isset($_POST['message'])) {
        $formData['message'] = filter_input(INPUT_POST, 'message', FILTER_SANITIZE_STRING);
    }

    // If there are no errors, save the data
    if (empty($errors)) {
        // Generate a unique filename for the data file
        $dataFile = 'form_data_' . date('Y-m-d') . '.txt';
        $logEntry = date('Y-m-d H:i:s') . " - " . 
                   "Name: " . ($formData['name'] ?? 'N/A') . ", " .
                   "Email: " . ($formData['email'] ?? 'N/A') . ", " .
                   "Message: " . ($formData['message'] ?? 'N/A') . "\n";
        
        // Append the form data to the log file
        file_put_contents($dataFile, $logEntry, FILE_APPEND | LOCK_EX);
        
        // Success response
        $result = [
            'status' => 'success',
            'message' => 'Form submitted successfully!',
            'data' => $formData
        ];
    } else {
        // Error response
        $result = [
            'status' => 'error',
            'message' => 'There were errors in the form submission',
            'errors' => $errors
        ];
    }
} else {
    // For GET requests, show a simple form
    $result = [
        'status' => 'form',
        'message' => 'Please submit the form below'
    ];
}

// Display the result
if ($result['status'] === 'form') {
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Handler</title>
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
        <h1>Form Handler Example</h1>
        <form method="POST" action="">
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
} else {
    // Display result after form submission
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Result</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .success { color: green; }
            .error { color: red; }
        </style>
    </head>
    <body>
        <h1>Form Submission Result</h1>
        <?php if ($result['status'] === 'success'): ?>
            <p class="success"><?php echo htmlspecialchars($result['message']); ?></p>
            <h3>Submitted Data:</h3>
            <ul>
                <?php foreach ($result['data'] as $key => $value): ?>
                    <li><strong><?php echo ucfirst(htmlspecialchars($key)); ?>:</strong> <?php echo htmlspecialchars($value); ?></li>
                <?php endforeach; ?>
            </ul>
        <?php else: ?>
            <p class="error"><?php echo htmlspecialchars($result['message']); ?></p>
            <?php if (!empty($result['errors'])): ?>
                <ul>
                    <?php foreach ($result['errors'] as $error): ?>
                        <li class="error"><?php echo htmlspecialchars($error); ?></li>
                    <?php endforeach; ?>
                </ul>
            <?php endif; ?>
        <?php endif; ?>
        <p><a href="">Go back to form</a></p>
    </body>
    </html>
    <?php
}
?>