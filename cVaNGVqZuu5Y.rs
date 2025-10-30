// Define an enum with different variants
enum Status {
    Success,
    Error(String),
    Warning(String),
    Info { message: String, code: i32 },
}

// Function that uses pattern matching to handle different enum values
fn handle_status(status: Status) -> String {
    match status {
        Status::Success => "Operation completed successfully!".to_string(),
        Status::Error(msg) => format!("Error occurred: {}", msg),
        Status::Warning(msg) => format!("Warning: {}", msg),
        Status::Info { message, code } => format!("Info: {} (code: {})", message, code),
    }
}

fn main() {
    // Test different enum values
    let statuses = vec![
        Status::Success,
        Status::Error("File not found".to_string()),
        Status::Warning("Low disk space".to_string()),
        Status::Info {
            message: "System initialized".to_string(),
            code: 200,
        },
    ];

    println!("Pattern matching results:");
    for status in statuses {
        println!("{}", handle_status(status));
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_pattern_matching() {
        assert_eq!(handle_status(Status::Success), "Operation completed successfully!");
        assert_eq!(
            handle_status(Status::Error("Test error".to_string())),
            "Error occurred: Test error"
        );
        assert_eq!(
            handle_status(Status::Warning("Test warning".to_string())),
            "Warning: Test warning"
        );
        assert_eq!(
            handle_status(Status::Info {
                message: "Test info".to_string(),
                code: 404
            }),
            "Info: Test info (code: 404)"
        );
    }
}